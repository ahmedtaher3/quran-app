import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/recite/cloud_stt.dart';
import 'package:untitled/features/recite/matcher.dart';
import 'package:untitled/features/recite/recite_view.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

enum _Phase { idle, qari, yourTurn, success, retry }

/// Talqeen: the qari recites an ayah, then the reciter repeats it.
/// Correct -> next ayah. Wrong, or no start within [ReciteOptions.helpDelay]
/// seconds -> the qari recites it again, until it's said right.
class TalqeenView extends StatefulWidget {
  final Sura sura;
  final ReciteOptions options;
  const TalqeenView({super.key, required this.sura, required this.options});

  @override
  State<TalqeenView> createState() => _TalqeenViewState();
}

class _TalqeenViewState extends State<TalqeenView> {
  final _speech = SpeechToText();
  final _rec = AudioRecorder();
  // OpenAI transcription when a key is set; drops to the on-device engine
  // for the rest of the session on the first failure.
  bool _cloud = false;
  bool _speechOk = false;
  String? _hint; // status line while the cloud path records / uploads
  List<ReciteAyah> _ayat = [];
  int _i = 0;
  _Phase _phase = _Phase.idle;
  bool _running = false, _ready = false, _showText = true;
  String? _localeId, _error;

  List<String> _heard = [];
  List<WordState> _states = [];
  Timer? _noStartTimer, _silenceTimer;
  bool _evaluating = false;
  int _repeats = 0; // replays across the session
  int _attempt = 0; // bumped on every replay; stale callbacks check it
  String _partial = ''; // what the recognizer heard this turn
  String? _micNote; // last engine error, for diagnosis
  bool _timerArmed = false; // no-start countdown runs once the mic is live

  // Speech engines stop on silence; after the child's last word, wait this
  // long before judging the attempt.
  static const _silence = Duration(milliseconds: 2500);

  // "the child is speaking" = this far above the room's own noise, measured
  // in the first [_calibrateTicks] reads of every turn; never below
  // [_minVoiceDb] so a silent room doesn't count breathing as speech.
  static const _aboveNoiseDb = 12.0;
  static const _minVoiceDb = -50.0;
  static const _calibrateTicks = 3; // 3 x 200 ms

  double _level = 0; // 0..1 for the on-screen voice meter
  // a real room never reads this low; only a recorder with no input does
  static const _deadMicDb = -100.0;

  @override
  void initState() {
    super.initState();
    // a child reciting won't touch the screen: keep it awake
    WakelockPlus.enable();
    _load();
  }

  Future<void> _load() async {
    final ayat = await loadReciteAyat(widget.sura.number);
    final cloud = CloudStt.available(); // runs while the speech engine starts
    final ok = await _speech.initialize(
      onStatus: _onStatus,
      onError: (e) {
        // shown small under the ayah: helps tell "didn't hear" from
        // "mic didn't start" when testing on a device
        debugPrint('TQ error=${e.errorMsg} permanent=${e.permanent}');
        if (mounted) setState(() => _micNote = e.errorMsg);
      },
    );
    if (ok) {
      final locales = await _speech.locales();
      _localeId = locales
          .map((l) => l.localeId)
          .firstWhere((id) => id.startsWith('ar'), orElse: () => 'ar_SA');
    }
    _cloud = await cloud;
    if (!mounted) return;
    _speechOk = ok;
    setState(() {
      _ayat = widget.options.run(ayat);
      _i = 0;
      _ready = ok || _cloud;
      if (!_ready) _error = context.l10n.reciteSpeechUnavailable;
      _resetStates();
    });
  }

  ReciteAyah get _a => _ayat[_i];

  void _resetStates() {
    _heard = [];
    _states = List.filled(_ayat[_i].expected.length, WordState.pending);
  }

  // ---- flow ----

  Future<void> _start() async {
    _running = true;
    await _playAyah();
  }

  Future<void> _pause() async {
    _running = false;
    _attempt++;
    _cancelTimers();
    await QuranPlayer.instance.stop();
    if (_speech.isListening) await _speech.stop();
    if (mounted) setState(() => _phase = _Phase.idle);
  }

  /// Qari recites the current ayah once, then it's the reciter's turn.
  Future<void> _playAyah() async {
    final attempt = ++_attempt;
    _cancelTimers();
    if (!mounted || !_running) return;
    // leave yourTurn BEFORE stopping the mic: the engine's stop status
    // would otherwise be read as "turn ended" and trigger another replay
    setState(() {
      _phase = _Phase.qari;
      _resetStates();
    });
    await _stopMic();
    if (!mounted || !_running || attempt != _attempt) return;
    final p = QuranPlayer.instance;
    // the speech plugin deactivates the audio session asynchronously after
    // stop; give it a moment so it doesn't cut the qari off mid-ayah
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted || !_running || attempt != _attempt) return;
    await p.play([_a.verse], suraName: suraTitle(widget.sura), once: true);
    await _waitForEnd(p.player);
    if (!mounted || !_running || attempt != _attempt) return;
    await p.stop(); // release the audio session for the mic
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted || !_running || attempt != _attempt) return;
    setState(() {
      _phase = _Phase.yourTurn;
      _partial = '';
      _micNote = null;
      _hint = null;
    });
    if (_cloud) return _listenCloud(attempt);
    _timerArmed = false;
    await _listen();
    // fallback: if the engine never reports "listening", still count down
    Timer(const Duration(seconds: 2), () {
      if (attempt == _attempt) _armNoStart(attempt);
    });
  }

  /// The reciter has [helpDelay] seconds from when the mic opens to start.
  void _armNoStart(int attempt) {
    if (_timerArmed || _phase != _Phase.yourTurn) return;
    _timerArmed = true;
    _noStartTimer?.cancel();
    _noStartTimer = Timer(Duration(seconds: widget.options.helpDelay), () {
      if (_heard.isEmpty && attempt == _attempt) _retry();
    });
  }

  /// Completes when the clip ends. Besides `completed`, treat an
  /// interruption (idle, or paused for >1.5s after playing) as the end so
  /// the session never hangs on "listen to the qari".
  Future<void> _waitForEnd(AudioPlayer player) async {
    final done = Completer<void>();
    var started = false;
    Timer? stall;
    final sub = player.playerStateStream.listen((st) {
      if (st.playing) {
        started = true;
        stall?.cancel();
      }
      final ended = st.processingState == ProcessingState.completed ||
          (started && st.processingState == ProcessingState.idle);
      if (ended && !done.isCompleted) done.complete();
      // paused while ready = interrupted; buffering is not an end
      if (started &&
          !st.playing &&
          !ended &&
          st.processingState == ProcessingState.ready) {
        stall?.cancel();
        stall = Timer(const Duration(milliseconds: 1500), () {
          if (!done.isCompleted) done.complete();
        });
      }
    });
    await done.future.timeout(const Duration(minutes: 3), onTimeout: () {});
    stall?.cancel();
    await sub.cancel();
  }

  Future<void> _listen() async {
    if (_speech.isListening) return;
    try {
      await _speech.listen(
        onResult: (r) {
          if (_phase != _Phase.yourTurn) return;
          _heard = tokens(r.recognizedWords);
          _partial = r.recognizedWords;
          debugPrint('TQ heard="${r.recognizedWords}" final=${r.finalResult}');
          final states =
              align(_a.expected, _heard, lenient: widget.options.lenient);
          setState(() => _states = states);
          _noStartTimer?.cancel();
          if (states.every((s) => s == WordState.correct)) {
            _evaluate(); // said it all: no need to wait for silence
          } else {
            _silenceTimer?.cancel();
            _silenceTimer = Timer(_silence, _evaluate);
          }
        },
        listenOptions: SpeechListenOptions(
          localeId: _localeId,
          listenMode: ListenMode.dictation,
          partialResults: true,
          cancelOnError: false,
          // longer than our own timers, so we decide when the turn ends
          pauseFor: Duration(seconds: widget.options.helpDelay + 5),
          listenFor: const Duration(minutes: 2),
        ),
      );
    } catch (_) {}
  }

  /// Cloud turn: record until the child stops talking, then transcribe.
  /// No voice within helpDelay -> replay; API failure -> on-device engine.
  Future<void> _listenCloud(int attempt) async {
    // ponytail: PCM stream (AVAudioEngine, like the on-device engine) saved
    // as WAV; the file recorder (AVAudioRecorder) writes an empty file on
    // iPadOS 26 after the qari plays. 16 kHz mono = 32 KB/s, 90 s fits the
    // proxy's 3 MB cap.
    const cfg = RecordConfig(
        encoder: AudioEncoder.pcm16bits, sampleRate: 16000, numChannels: 1);
    final pcm = BytesBuilder(copy: false);
    StreamSubscription<Uint8List>? data;
    try {
      if (!await _rec.hasPermission()) throw Exception('no mic permission');
      data = (await _rec.startStream(cfg)).listen(pcm.add);
    } catch (e) {
      return _cloudFailed(attempt, e);
    }
    if (!mounted || !_running || attempt != _attempt) return;
    setState(() {
      _hint = null;
      _level = 0;
    });
    final start = DateTime.now();
    final maxLen = Duration(seconds: (_a.expected.length * 2 + 6).clamp(10, 90));
    DateTime? lastVoice;
    var loudest = -200.0;
    final noise = <double>[];
    var gate = -35.0;
    final spoke = Completer<bool>();
    void end(bool v) => spoke.isCompleted ? null : spoke.complete(v);
    // ponytail: polled on our own timer, not the plugin's amplitude stream:
    // when the input dies mid-turn (seen on the last ayah) that stream just
    // stops and the turn would wait forever; a dead read counts as silence
    var busy = false;
    final tick = Timer.periodic(const Duration(milliseconds: 200), (_) async {
      if (busy || spoke.isCompleted) return;
      busy = true;
      double level;
      try {
        level = (await _rec.getAmplitude().timeout(const Duration(seconds: 1)))
            .current;
      } catch (_) {
        level = -160;
      }
      busy = false;
      final now = DateTime.now();
      if (attempt != _attempt || !mounted) return end(false);
      if (level > loudest) loudest = level;
      if (noise.length < _calibrateTicks) {
        noise.add(level);
        final quiet = noise.reduce((a, b) => a + b) / noise.length;
        gate = quiet + _aboveNoiseDb < _minVoiceDb
            ? _minVoiceDb
            : quiet + _aboveNoiseDb;
      } else if (level > gate) {
        lastVoice = now;
      }
      setState(() {
        _hint = null;
        // gate-20 dB .. gate+20 dB fills the meter
        _level = ((level - gate + 20) / 40).clamp(0.0, 1.0);
      });
      if (lastVoice != null && now.difference(lastVoice!) > _silence) {
        end(true);
      } else if (lastVoice == null &&
          now.difference(start).inSeconds >= widget.options.helpDelay) {
        end(false);
      } else if (now.difference(start) > maxLen) {
        end(lastVoice != null);
      }
    });
    final said = await spoke.future;
    tick.cancel();
    try {
      await _rec.stop().timeout(const Duration(seconds: 2));
    } catch (_) {}
    await data.cancel().timeout(const Duration(seconds: 1), onTimeout: () {});
    if (!mounted || !_running || attempt != _attempt) return;
    // a dead input (no sound at all, not even room noise): hand the turn to the
    // on-device engine instead of replaying the qari forever
    if (!said && loudest < _deadMicDb) {
      return _cloudFailed(attempt, Exception('mic silent ($loudest dB)'));
    }
    if (!said) return _retry();

    setState(() => _hint = context.l10n.talqeenChecking);
    final String text;
    try {
      final path = '${(await getTemporaryDirectory()).path}/talqeen.wav';
      await File(path).writeAsBytes(wav(pcm.takeBytes(), cfg.sampleRate));
      text = await CloudStt.transcribe(path, prompt: _a.verse.text);
    } catch (e) {
      return _cloudFailed(attempt, e);
    }
    debugPrint('TQ cloud heard="$text"');
    if (!mounted || !_running || attempt != _attempt) return;
    _heard = tokens(text);
    setState(() {
      _partial = text;
      _states = align(_a.expected, _heard, lenient: widget.options.lenient);
    });
    _heard.isEmpty ? await _retry() : await _evaluate();
  }

  /// Switches this session to on-device recognition and reopens the mic
  /// for the same turn, so the child isn't penalised for a network error.
  Future<void> _cloudFailed(int attempt, Object e) async {
    debugPrint('TQ cloud failed: $e');
    _cloud = false;
    try {
      if (await _rec.isRecording()) await _rec.stop();
    } catch (_) {}
    if (!mounted || attempt != _attempt) return;
    if (!_speechOk) {
      setState(() => _error = context.l10n.talqeenCloudUnreachable);
      return _pause();
    }
    setState(() {
      _hint = null;
      _micNote = context.l10n.talqeenCloudFallback;
    });
    _timerArmed = false;
    await _listen();
    Timer(const Duration(seconds: 2), () {
      if (attempt == _attempt) _armNoStart(attempt);
    });
  }

  void _onStatus(String status) {
    debugPrint('TQ status=$status phase=$_phase heard=${_heard.length}');
    if (status == 'listening' && _phase == _Phase.yourTurn) {
      _armNoStart(_attempt);
      return;
    }
    if ((status == 'done' || status == 'notListening') &&
        _running &&
        _phase == _Phase.yourTurn &&
        !_evaluating) {
      if (_heard.isNotEmpty) {
        _evaluate();
      } else {
        // the engine stopped before hearing anything (it often does right
        // after audio playback): reopen the mic. Replaying the ayah is the
        // no-start timer's job, so the child still gets the full wait.
        final attempt = _attempt;
        Future.delayed(const Duration(milliseconds: 400), () {
          if (attempt == _attempt &&
              _running &&
              _phase == _Phase.yourTurn &&
              !_speech.isListening) {
            _listen();
          }
        });
      }
    }
  }

  Future<void> _evaluate() async {
    if (_evaluating || _phase != _Phase.yourTurn) return;
    _evaluating = true;
    _cancelTimers();
    final passed =
        _states.isNotEmpty && _states.every((s) => s == WordState.correct);
    if (!passed) {
      // unsaid words count as missed so the child sees what was wrong
      setState(() => _states = [
            for (final s in _states)
              s == WordState.pending ? WordState.missed : s
          ]);
      _evaluating = false;
      await _retry();
      return;
    }
    setState(() => _phase = _Phase.success);
    await _stopMic();
    await Future.delayed(const Duration(milliseconds: 1200));
    _evaluating = false;
    if (!mounted || !_running) return;
    if (_i + 1 >= _ayat.length) {
      _running = false;
      _finish();
      return;
    }
    setState(() => _i++);
    await _playAyah();
  }

  Future<void> _retry() async {
    debugPrint('TQ retry heard=${_heard.length}');
    _cancelTimers();
    if (!mounted || !_running) return;
    _repeats++;
    setState(() => _phase = _Phase.retry); // before the mic stops, see above
    await _stopMic();
    await Future.delayed(const Duration(milliseconds: 1500));
    await _playAyah();
  }

  Future<void> _skip() async {
    if (_i + 1 >= _ayat.length) return;
    _attempt++;
    _cancelTimers();
    await QuranPlayer.instance.stop();
    setState(() {
      _i++;
      _resetStates();
    });
    if (_running) await _playAyah();
  }

  Future<void> _stopMic() async {
    try {
      if (await _rec.isRecording()) await _rec.stop();
    } catch (_) {}
    if (!_speech.isListening) return;
    await _speech.stop();
    for (var t = 0; t < 20 && _speech.isListening; t++) {
      await Future.delayed(const Duration(milliseconds: 100));
    }
  }

  void _cancelTimers() {
    _noStartTimer?.cancel();
    _silenceTimer?.cancel();
  }

  void _finish() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.talqeenFinished, textAlign: TextAlign.center),
        content: Text(
          _repeats == 0
              ? context.l10n.talqeenFirstTry
              : context.l10n.talqeenRepeats(_repeats),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(context.l10n.reciteOk),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _running = false;
    _attempt++;
    _cancelTimers();
    _speech.cancel();
    _rec.dispose();
    QuranPlayer.instance.stop();
    super.dispose();
  }

  // ---- UI ----

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(context.l10n.talqeenTitle(suraTitle(widget.sura)),
            style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: _showText
                ? context.l10n.reciteHideText
                : context.l10n.reciteShowText,
            icon: Icon(
                _showText
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
                color: Colors.white),
            onPressed: () => setState(() => _showText = !_showText),
          ),
        ],
        bottom: _ayat.isEmpty
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(4),
                child: LinearProgressIndicator(
                  // a passed ayah counts: the bar fills on the last one
                  value: (_i + (_phase == _Phase.success ? 1 : 0)) /
                      _ayat.length,
                  backgroundColor: Colors.white24,
                  color: const Color(0xFFFFB300),
                ),
              ),
      ),
      body: _ayat.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(reciteHeader(context, widget.options, _a.verse.ayaNumber ?? 1, _i, _ayat.length),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColors.heading,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _phaseBanner(),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: _phaseColor, width: 2),
                        ),
                        child: Center(
                          child: SingleChildScrollView(child: _words()),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _phase == _Phase.yourTurn
                          ? (_partial.isNotEmpty
                              ? context.l10n.talqeenHeard(_partial)
                              : _checking
                                  ? " "
                                  : _hint != null
                                  ? _hint!
                                  : _micNote != null
                                  ? context.l10n.talqeenMic(_micNote!)
                                  : context.l10n.talqeenListening)
                          : " ",
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.subtle, fontSize: 14),
                    ),
                    // voice meter while the cloud path records
                    if (_phase == _Phase.yourTurn && _cloud && _hint == null)
                      ExcludeSemantics(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(60, 8, 60, 0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _level,
                              minHeight: 6,
                              backgroundColor: AppColors.tealSoft,
                              color: Colors.red.shade400,
                            ),
                          ),
                        ),
                      ),
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(_error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red)),
                      ),
                    const SizedBox(height: 16),
                    _controls(),
                  ],
                ),
              ),
            ),
    );
  }

  /// The recording went up to the cloud and we wait for what it heard.
  bool get _checking =>
      _phase == _Phase.yourTurn && _hint == context.l10n.talqeenChecking;

  Color get _phaseColor => _checking ? Colors.teal : switch (_phase) {
        _Phase.qari => Colors.teal,
        _Phase.yourTurn => Colors.red.shade400,
        _Phase.success => Colors.green,
        _Phase.retry => Colors.orange,
        _Phase.idle => Colors.teal.shade100,
      };

  Widget _phaseBanner() {
    final (icon, text) = switch (_phase) {
      _Phase.idle => (
          Icons.play_circle_outline_rounded,
          context.l10n.talqeenIdle
        ),
      _Phase.qari => (Icons.headphones_rounded, context.l10n.talqeenQari),
      _Phase.yourTurn => (Icons.mic_rounded, context.l10n.talqeenYourTurn),
      _Phase.success => (Icons.check_circle_rounded, context.l10n.talqeenWellDone),
      _Phase.retry => (Icons.replay_rounded, context.l10n.talqeenRetry),
    };
    if (_checking) return _checkingBanner();
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: _phaseColor.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: _phaseColor, size: 28),
          const SizedBox(width: 10),
          Text(text,
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _phaseColor)),
        ],
      ),
    );
  }

  /// Spinner and a running bar, so the wait reads as work in progress.
  Widget _checkingBanner() => Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        decoration: BoxDecoration(
          color: Colors.teal.withOpacity(0.12),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    strokeWidth: 3, color: Colors.teal)),
            const SizedBox(width: 12),
            Flexible(
              child: Text(context.l10n.talqeenChecking,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal)),
            ),
          ]),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
                minHeight: 5,
                color: Colors.teal,
                backgroundColor: AppColors.tealSoft),
          ),
        ]),
      );

  Widget _words() {
    return Wrap(
      alignment: WrapAlignment.center,
      textDirection: TextDirection.rtl, // Quran words flow right to left
      spacing: 8,
      runSpacing: 12,
      children: [
        for (var k = 0; k < _a.display.length; k++)
          _word(_a.display[k],
              k < _states.length ? _states[k] : WordState.pending),
      ],
    );
  }

  Widget _word(String text, WordState s) {
    if (!_showText && s == WordState.pending) {
      return Container(
        width: 14.0 * text.length.clamp(2, 6),
        height: 28,
        margin: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          color: AppColors.tealSoft,
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }
    final color = switch (s) {
      WordState.correct => Colors.green.shade600,
      WordState.missed => Colors.red.shade600,
      WordState.pending => AppColors.text,
    };
    return Text(text,
        textDirection: TextDirection.rtl,
        style: AppSettings.instance.quranStyle(color: color));
  }

  Widget _controls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton.icon(
          onPressed: _running ? _playAyah : null,
          icon: const Icon(Icons.replay_rounded),
          label: Text(context.l10n.talqeenReplay),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: !_ready
              ? null
              : _running
                  ? _pause
                  : _start,
          child: Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              color: !_ready
                  ? Colors.grey
                  : _running
                      ? Colors.red.shade400
                      : _teal,
              shape: BoxShape.circle,
            ),
            child: Icon(
                _running ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 44),
          ),
        ),
        const SizedBox(width: 16),
        TextButton.icon(
          onPressed: _i + 1 < _ayat.length ? _skip : null,
          // next points along the reading direction: left in RTL
          icon: Icon(Directionality.of(context) == TextDirection.rtl
              ? Icons.skip_previous_rounded
              : Icons.skip_next_rounded),
          label: Text(context.l10n.talqeenNext),
        ),
      ],
    );
  }
}
