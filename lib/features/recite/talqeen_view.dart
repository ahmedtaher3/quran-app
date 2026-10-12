import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/recite/matcher.dart';
import 'package:untitled/features/recite/recite_view.dart';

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

  // Speech engines stop on silence; after the child's last word, wait this
  // long before judging the attempt.
  static const _silence = Duration(milliseconds: 2500);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ayat = await loadReciteAyat(widget.sura.number);
    final ok = await _speech.initialize(
      onStatus: _onStatus,
      onError: (e) {}, // engine hiccups while the audio session switches
    );
    if (ok) {
      final locales = await _speech.locales();
      _localeId = locales
          .map((l) => l.localeId)
          .firstWhere((id) => id.startsWith('ar'), orElse: () => 'ar_SA');
    }
    if (!mounted) return;
    setState(() {
      _ayat = ayat;
      _i = (widget.options.startAya - 1).clamp(0, ayat.length - 1);
      _ready = ok;
      if (!ok) _error = "التعرّف على الصوت غير متاح على هذا الجهاز";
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
    await p.play([_a.verse], suraName: widget.sura.name, once: true);
    await _waitForEnd(p.player);
    if (!mounted || !_running || attempt != _attempt) return;
    await p.stop(); // release the audio session for the mic
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted || !_running || attempt != _attempt) return;
    setState(() => _phase = _Phase.yourTurn);
    await _listen();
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
      if (started && !st.playing && !ended) {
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

  void _onStatus(String status) {
    // engine ended the turn on its own (long silence): judge what we have
    if ((status == 'done' || status == 'notListening') &&
        _running &&
        _phase == _Phase.yourTurn &&
        !_evaluating) {
      if (_heard.isEmpty) {
        _retry();
      } else {
        _evaluate();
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
        title: const Text("أحسنت! أتممت التلقين", textAlign: TextAlign.center),
        content: Text(
          _repeats == 0
              ? "قرأت كل الآيات من أول مرة"
              : "أُعيدت الآيات $_repeats مرة حتى أتقنتها",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("تم"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _running = false;
    _attempt++;
    _cancelTimers();
    _speech.cancel();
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
        title: Text("تلقين • ${widget.sura.name}",
            style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: _showText ? "إخفاء النص" : "إظهار النص",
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
                  value: _i / _ayat.length,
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
                    Text("الآية ${_a.verse.ayaNumber} من ${_ayat.length}",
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

  Color get _phaseColor => switch (_phase) {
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
          "اضغط ابدأ ليقرأ القارئ الآية"
        ),
      _Phase.qari => (Icons.headphones_rounded, "استمع للقارئ…"),
      _Phase.yourTurn => (Icons.mic_rounded, "دورك! اقرأ الآية"),
      _Phase.success => (Icons.check_circle_rounded, "أحسنت!"),
      _Phase.retry => (Icons.replay_rounded, "لنسمعها مرة أخرى"),
    };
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

  Widget _words() {
    return Wrap(
      alignment: WrapAlignment.center,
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
    return Text(text, style: AppSettings.instance.quranStyle(color: color));
  }

  Widget _controls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton.icon(
          onPressed: _running ? _playAyah : null,
          icon: const Icon(Icons.replay_rounded),
          label: const Text("أعِد"),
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
          icon: const Icon(Icons.skip_previous_rounded), // RTL: next is left
          label: const Text("التالية"),
        ),
      ],
    );
  }
}
