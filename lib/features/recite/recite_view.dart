import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:just_audio/just_audio.dart';
import 'package:untitled/core/constants/app_constants.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/recite/matcher.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart'
    show uiNum;
import 'package:untitled/features/recite/talqeen_view.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

/// Session settings chosen before reciting; the last choice is remembered.
class ReciteOptions {
  final int startAya;
  final int endAya; // last ayah of the range; 0 = to the end of the sura
  final int rounds; // how many times the range is recited in a row
  final bool help; // play the next word when the reciter gets stuck
  final int helpDelay; // seconds of no progress before helping
  final bool lenient; // tolerate unclear (e.g. children's) pronunciation
  /// Talqeen: the qari recites each ayah, the reciter repeats it; wrong or
  /// late answers replay the ayah. [helpDelay] is then the wait before replay.
  final bool talqeen;
  const ReciteOptions(
      {this.startAya = 1,
      this.endAya = 0,
      this.rounds = 1,
      this.help = true,
      this.helpDelay = 5,
      this.lenient = false,
      this.talqeen = false});

  static Future<ReciteOptions> load() async {
    final p = await SharedPreferences.getInstance();
    return ReciteOptions(
      help: p.getBool('recite_help') ?? true,
      helpDelay: p.getInt('recite_help_delay') ?? 5,
      lenient: p.getBool('recite_lenient') ?? false,
      talqeen: p.getBool('recite_talqeen') ?? false,
    );
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('recite_help', help);
    await p.setInt('recite_help_delay', helpDelay);
    await p.setBool('recite_lenient', lenient);
    await p.setBool('recite_talqeen', talqeen);
  }

  /// The ayat a session goes through: the chosen range, [rounds] times.
  /// Repeating the list keeps the sessions' advance/skip/finish unchanged.
  List<T> run<T>(List<T> sura) {
    if (sura.isEmpty) return sura;
    final from = (startAya - 1).clamp(0, sura.length - 1);
    final to =
        (endAya <= 0 ? sura.length : endAya).clamp(from + 1, sura.length);
    final once = sura.sublist(from, to);
    return [for (var r = 0; r < rounds.clamp(1, 20); r++) ...once];
  }
}

/// "الآية ٥", plus "المرة ١ من ٢" when the range is repeated.
String reciteHeader(
    BuildContext context, ReciteOptions o, int aya, int i, int runLength) {
  final l = context.l10n;
  final ayah = l.reciteAyahN(uiNum(aya));
  final rounds = o.rounds.clamp(1, 20);
  if (rounds == 1) return ayah;
  final round = i ~/ (runLength ~/ rounds) + 1;
  return '$ayah  •  ${l.reciteRoundOf(uiNum(round), uiNum(rounds))}';
}

/// Opens the setup page for [s]; it starts the session itself and stays
/// underneath, so "start" again after a session recites once more.
Future<void> openReciteSetup(BuildContext context, Sura s) async {
  final saved = await ReciteOptions.load();
  if (!context.mounted) return;
  await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => ReciteSetupView(sura: s, initial: saved)));
}

/// One page, three plain questions: how, which ayat, how many times.
/// Expert settings sit folded under "more settings".
class ReciteSetupView extends StatefulWidget {
  final Sura sura;
  final ReciteOptions initial;
  const ReciteSetupView({super.key, required this.sura, required this.initial});

  @override
  State<ReciteSetupView> createState() => _ReciteSetupViewState();
}

class _ReciteSetupViewState extends State<ReciteSetupView> {
  late final int _max = widget.sura.ayahs;
  late int _from = 1;
  // short suras: all of it; long ones: the first 10 ayat
  late int _to = _max <= 15 ? _max : 10;
  int _rounds = 1; // not remembered: a saved "5 times" would surprise
  late bool _talqeen = widget.initial.talqeen;
  late bool _help = widget.initial.help;
  late bool _lenient = widget.initial.lenient;
  String _reciter = QuranPlayer.instance.reciterId;

  bool get _whole => _from == 1 && _to == _max;

  void _setFrom(int v) => setState(() {
        _from = v.clamp(1, _max);
        if (_to < _from) _to = _from; // "to" follows "from"
      });

  void _setTo(int v) => setState(() {
        _to = v.clamp(1, _max);
        if (_from > _to) _from = _to;
      });

  Future<void> _start() async {
    final o = ReciteOptions(
        startAya: _from,
        endAya: _to,
        rounds: _rounds,
        help: _help,
        helpDelay: widget.initial.helpDelay,
        lenient: _lenient,
        talqeen: _talqeen);
    o.save();
    if (_talqeen) QuranPlayer.instance.setReciter(_reciter);
    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => _talqeen
              ? TalqeenView(sura: widget.sura, options: o)
              : ReciteView(sura: widget.sura, options: o)),
    );
  }

  String get _startLabel {
    final l = context.l10n;
    final range = _whole
        ? l.reciteWholeSura
        : l.reciteAyatRange(uiNum(_from), uiNum(_to));
    final times = _rounds > 1 ? ' • ${l.reciteRounds(_rounds)}' : '';
    return '${l.reciteGo} • $range$times';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(l.reciteSetupTitle(suraTitle(widget.sura)),
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          _heading(l.reciteHowTitle),
          _modeCard(false, Icons.record_voice_over_rounded,
              l.reciteModeMemoryTitle, l.reciteModeMemorySub),
          const SizedBox(height: 10),
          _modeCard(true, Icons.headphones_rounded, l.reciteModeTalqeenTitle,
              l.reciteModeTalqeenSub),
          if (_talqeen) ...[
            const SizedBox(height: 10),
            _reciterPicker(),
          ],
          const SizedBox(height: 24),
          _heading(l.reciteAyatTitle),
          _stepper(l.reciteFromAyah, _from, _setFrom),
          const SizedBox(height: 8),
          _stepper(l.reciteToAyah, _to, _setTo),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilterChip(
              label: Text(l.reciteWholeSura),
              selected: _whole,
              onSelected: (_) => setState(() {
                _from = 1;
                _to = _max;
              }),
            ),
          ),
          const SizedBox(height: 24),
          _heading(l.reciteRoundsTitle),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final n in const [1, 2, 3, 5])
                ChoiceChip(
                  label: Text(l.reciteRounds(n)),
                  selected: _rounds == n,
                  onSelected: (_) => setState(() => _rounds = n),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Theme(
            // no divider lines around the folded section
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: EdgeInsets.zero,
              childrenPadding: EdgeInsets.zero,
              leading: const Icon(Icons.tune_rounded, color: _teal),
              title: Text(l.reciteMoreSettings),
              children: [
                if (!_talqeen)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _help,
                    onChanged: (v) => setState(() => _help = v),
                    title: Text(l.reciteHelp),
                    subtitle: Text(l.reciteHelpDesc),
                  ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _lenient,
                  onChanged: (v) => setState(() => _lenient = v),
                  title: Text(l.reciteLenient),
                  subtitle: Text(l.reciteLenientDesc),
                ),
              ],
            ),
          ),
        ],
      ),
      // a hairline over the pinned button: on an SE the list ended right
      // under "كم مرة؟" and looked finished, the choices out of sight
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.border))),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: ElevatedButton.icon(
              onPressed: _start,
              icon: const Icon(Icons.mic_rounded),
              label: Text(_startLabel, textAlign: TextAlign.center),
              style: ElevatedButton.styleFrom(
                backgroundColor: _teal,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 58),
                textStyle:
                    const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _heading(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(t,
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.heading)),
      );

  Widget _modeCard(bool talqeen, IconData icon, String title, String sub) {
    final on = _talqeen == talqeen;
    return Semantics(
      selected: on,
      button: true,
      child: Material(
        color: on ? _teal : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => _talqeen = talqeen),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: on ? _teal : AppColors.border),
            ),
            child: Row(
              children: [
                Icon(icon, size: 32, color: on ? Colors.white : _teal),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: on ? Colors.white : AppColors.text)),
                      const SizedBox(height: 2),
                      Text(sub,
                          style: TextStyle(
                              color: on ? Colors.white70 : AppColors.subtle)),
                    ],
                  ),
                ),
                if (on) const Icon(Icons.check_circle, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// "from ayah [- 5 +]": the number opens a keypad; long suras stay usable.
  Widget _stepper(String label, int value, ValueChanged<int> set) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 17))),
          IconButton(
            tooltip: l.reciteLess(label),
            icon: const Icon(Icons.remove_circle_outline, color: _teal),
            onPressed: value > 1 ? () => set(value - 1) : null,
          ),
          Semantics(
            label: label,
            value: uiNum(value),
            button: true,
            hint: l.reciteTypeNumber,
            excludeSemantics: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => _typeNumber(label, value, set),
              child: Container(
                constraints: const BoxConstraints(minWidth: 56),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.tealSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(uiNum(value),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          IconButton(
            tooltip: l.reciteMore(label),
            icon: const Icon(Icons.add_circle_outline, color: _teal),
            onPressed: value < _max ? () => set(value + 1) : null,
          ),
        ],
      ),
    );
  }

  Future<void> _typeNumber(
      String label, int value, ValueChanged<int> set) async {
    final c = TextEditingController(text: '$value');
    final n = await showDialog<int>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(label),
        content: TextField(
          controller: c,
          autofocus: true,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24),
          decoration:
              InputDecoration(helperText: context.l10n.reciteAyahCount(_max)),
          onSubmitted: (t) => Navigator.pop(d, int.tryParse(_digits(t))),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(d),
              child: Text(MaterialLocalizations.of(d).cancelButtonLabel)),
          FilledButton(
              onPressed: () => Navigator.pop(d, int.tryParse(_digits(c.text))),
              child: Text(MaterialLocalizations.of(d).okButtonLabel)),
        ],
      ),
    );
    c.dispose();
    if (n != null) set(n);
  }

  /// Arabic-Indic keypads type ٠-٩.
  static String _digits(String t) {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    for (var i = 0; i < 10; i++) {
      t = t.replaceAll(ar[i], '$i');
    }
    return t.trim();
  }

  Widget _reciterPicker() => DropdownButtonFormField<String>(
        value: _reciter,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: context.l10n.reciteReciter,
          filled: true,
          fillColor: AppColors.tealSoft,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        items: [
          // teaching recitations first: clearest for children
          for (final r in [
            ...reciters.where((r) => r.forKids),
            ...reciters.where((r) => !r.forKids),
          ])
            DropdownMenuItem(
              value: r.id,
              child: Row(
                children: [
                  if (r.forKids)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Icon(Icons.child_care_rounded,
                          size: 18, color: Colors.orange.shade600),
                    ),
                  Flexible(
                      child: Text(r.name, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ),
        ],
        onChanged: (v) => setState(() => _reciter = v ?? _reciter),
      );
}

/// Pick a sura, then recite it from memory with live word checking.
/// Sura search: by number (Western or Arabic-Indic digits) or by name,
/// ignoring diacritics, hamza/taa-marbuta variants and the word "سورة".
bool suraMatches(String name, int number, String query) {
  const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  var q = query;
  for (var i = 0; i < 10; i++) {
    q = q.replaceAll(arabicDigits[i], '$i');
  }
  final digits = q.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.isNotEmpty) return '$number' == digits;
  final text = normalizeArabic(q).replaceAll('سوره', '').trim();
  if (text.isEmpty) return query.trim().isEmpty;
  return normalizeArabic(name).replaceAll('سوره', '').contains(text);
}

class ReciteStartView extends StatefulWidget {
  const ReciteStartView({super.key});

  @override
  State<ReciteStartView> createState() => _ReciteStartViewState();
}

class _ReciteStartViewState extends State<ReciteStartView> {
  final _suras = DBHelper.getSuras();
  String _q = '';

  bool _match(Sura s) =>
      suraMatches(s.name, s.number, _q) ||
      (_q.trim().isNotEmpty &&
          s.englishName.toLowerCase().contains(_q.trim().toLowerCase()));

  Future<void> _open(Sura s) => openReciteSetup(context, s);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(context.l10n.reciteTitle,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              onChanged: (v) => setState(() => _q = v),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: context.l10n.reciteSearchHint,
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: AppColors.surface,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Sura>>(
        future: _suras,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snap.data!.where(_match).toList();
          if (list.isEmpty) {
            return Center(
              child: Text(context.l10n.reciteNoSura,
                  style: TextStyle(color: AppColors.subtle)),
            );
          }
          return ListView.builder(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemCount: list.length,
            itemBuilder: (context, i) {
              final s = list[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.tealSoft,
                  child: Text("${s.number}",
                      style: const TextStyle(color: _teal, fontSize: 13)),
                ),
                title: Text(suraTitle(s)),
                subtitle: Text(context.l10n.reciteAyahCount(s.ayahs)),
                trailing: const Icon(Icons.mic_rounded, color: _teal),
                onTap: () => _open(s),
              );
            },
          );
        },
      ),
    );
  }
}

/// Words of every ayah in a sura, ready for recitation checking.
Future<List<ReciteAyah>> loadReciteAyat(int sura) async {
  final verses = await DBHelper.getVersesBySura(sura);
  final ayat = <ReciteAyah>[];
  for (final v in verses) {
    final words = (await DBHelper.getWordsByAyah(v.id))
        .where((w) => w.charType == 'word');
    final display = words.map((w) => w.text).toList();
    final expected = words.map((w) => normalizeArabic(w.simple)).toList();
    final audio = words.map((w) => w.audio).toList();
    ayat.add(display.isEmpty
        ? ReciteAyah(v, v.text.split(' '), tokens(v.text),
            List.filled(v.text.split(' ').length, ''))
        : ReciteAyah(v, display, expected, audio));
  }
  return ayat;
}

class ReciteAyah {
  final Verse verse;
  final List<String> display; // uthmani words
  final List<String> expected; // normalized simple spellings
  final List<String> audio; // per-word pronunciation clip ('' if none)
  ReciteAyah(this.verse, this.display, this.expected, this.audio);
}

class ReciteView extends StatefulWidget {
  final Sura sura;
  final ReciteOptions options;
  const ReciteView(
      {super.key, required this.sura, this.options = const ReciteOptions()});

  @override
  State<ReciteView> createState() => _ReciteViewState();
}

class _ReciteViewState extends State<ReciteView> {
  final _speech = SpeechToText();
  List<ReciteAyah> _ayat = [];
  int _i = 0;
  List<WordState> _states = [];
  // Recognition keeps running across ayat; restarting the engine per ayah
  // crashes the iOS plugin. _consumed marks where the current ayah starts.
  List<String> _heardBefore = []; // words from earlier engine sessions
  List<String> _heardNow = [];
  int _consumed = 0;
  bool _starting = false;
  List<String> get _heard => [..._heardBefore, ..._heardNow];
  String _partial = '';
  bool _ready = false, _listening = false, _active = false, _hideText = true;
  String? _error;
  String? _localeId;
  int _correctWords = 0, _totalWords = 0;

  // --- help: say the next word when the reciter is stuck ---
  Timer? _helpTimer;
  bool _helping = false; // mic paused while the hint plays
  final Set<int> _helped = {}; // word indices in the current ayah
  int _helpCount = 0;
  int _progress = 0; // correct words so far in this ayah
  DateTime? _helpEndedAt;
  int _sinceHelp() => _helpEndedAt == null
      ? 999
      : DateTime.now().difference(_helpEndedAt!).inSeconds;

  @override
  void initState() {
    super.initState();
    // a child reciting won't touch the screen: keep it awake
    WakelockPlus.enable();
    _load();
  }

  Future<void> _load() async {
    final ayat = await loadReciteAyat(widget.sura.number);
    final ok = await _speech.initialize(
      onStatus: _onStatus,
      onError: (e) {
        // no-speech timeouts are normal pauses, not errors worth showing
        const silent = {'error_no_match', 'error_speech_timeout'};
        // the mic briefly fails while it hands the audio session back after a
        // help clip; that's expected and retried, not a user-facing error
        if (!mounted ||
            _helping ||
            _sinceHelp() < 3 ||
            silent.contains(e.errorMsg)) {
          return;
        }
        setState(() => _error = context.l10n.reciteListenError);
      },
    );
    if (ok) {
      final locales = await _speech.locales();
      _localeId = locales
          .map((l) => l.localeId)
          .firstWhere((id) => id.startsWith('ar'), orElse: () => 'ar_SA');
    }
    if (!mounted) return;
    setState(() {
      _ayat = widget.options.run(ayat);
      _i = 0;
      _states = List.filled(_ayat[_i].expected.length, WordState.pending);
      _ready = ok;
      if (!ok) _error = context.l10n.reciteSpeechUnavailable;
    });
  }

  void _onStatus(String status) {
    final listening = status == 'listening';
    if (mounted) {
      setState(() {
        _listening = listening;
        if (listening) _error = null; // recovered
      });
    }
    // only start a countdown that isn't running: on silence the engine
    // stops after a few seconds and we reopen it, and re-arming on every
    // reopen kept pushing help back forever when the reciter never started
    if (listening && !(_helpTimer?.isActive ?? false)) _armHelp();
    // engines stop after a pause; keep going while the user wants to recite
    if ((status == 'done' || status == 'notListening') &&
        _active &&
        !_helping) {
      _heardBefore = [..._heardBefore, ..._heardNow];
      _heardNow = [];
      Future.delayed(const Duration(milliseconds: 600), () {
        if (_active && mounted && !_speech.isListening) _listen();
      });
    }
  }

  Future<void> _listen() async {
    if (_starting || _speech.isListening) return;
    _starting = true;
    setState(() => _error = null);
    await QuranPlayer.instance.stop(); // shares the audio session
    try {
      await _speech.listen(
        onResult: (r) {
          _heardNow = tokens(r.recognizedWords);
          _partial = r.recognizedWords;
          _check();
        },
        listenOptions: SpeechListenOptions(
          localeId: _localeId,
          listenMode: ListenMode.dictation,
          partialResults: true,
          cancelOnError: false,
          // longer than the help delay, so help fires before the engine
          // gives up on silence
          pauseFor: Duration(seconds: widget.options.helpDelay + 5),
          listenFor: const Duration(minutes: 3),
        ),
      );
    } finally {
      _starting = false;
    }
  }

  void _check() {
    final a = _ayat[_i];
    final heard = _heard;
    final states = align(
        a.expected, heard.skip(_consumed.clamp(0, heard.length)).toList(),
        lenient: widget.options.lenient);
    final progress = states.where((x) => x == WordState.correct).length;
    if (progress != _progress) {
      _progress = progress;
      _armHelp(); // moving again: restart the stuck countdown
    }
    setState(() => _states = states);
    if (states.isNotEmpty && states.last == WordState.correct) _advance();
  }

  void _advance() {
    // words given by the helper don't count toward accuracy
    _correctWords += [
      for (var k = 0; k < _states.length; k++)
        if (_states[k] == WordState.correct && !_helped.contains(k)) k
    ].length;
    _totalWords += _states.length;
    if (_i + 1 >= _ayat.length) {
      _stop();
      _finish();
      return;
    }
    _consumed = _heard.length;
    _partial = '';
    _helped.clear();
    _progress = 0;
    _armHelp();
    setState(() {
      _i++;
      _states = List.filled(_ayat[_i].expected.length, WordState.pending);
    });
  }

  void _armHelp() {
    _helpTimer?.cancel();
    if (!widget.options.help || !_active) return;
    _helpTimer = Timer(Duration(seconds: widget.options.helpDelay), _giveHelp);
  }

  /// Pause the mic (so it doesn't hear the hint), play the next word's
  /// recorded pronunciation, then listen again. The word is NOT counted:
  /// it stays hidden until the reciter says it themself, and the hint
  /// repeats every [helpDelay] seconds until they do.
  Future<void> _giveHelp() async {
    if (!_active || _helping || !mounted) return;
    final idx = _states.indexOf(WordState.pending);
    if (idx < 0) return;
    final a = _ayat[_i];
    _helping = true;
    if (!_helped.contains(idx)) _helpCount++; // distinct words, not repeats
    if (_speech.isListening) {
      await _speech.stop();
      for (var t = 0; t < 20 && _speech.isListening; t++) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
    }
    _heardBefore = [..._heardBefore, ..._heardNow];
    _heardNow = [];
    setState(() => _helped.add(idx));
    final clip = idx < a.audio.length ? a.audio[idx] : '';
    if (clip.isNotEmpty) {
      final p = QuranPlayer.instance;
      await p.playClip(AppConstants.wordAudioUrl(clip), title: a.display[idx]);
      await p.player.processingStateStream
          .firstWhere((st) => st == ProcessingState.completed)
          .timeout(const Duration(seconds: 6),
              onTimeout: () => ProcessingState.completed);
    }
    await Future.delayed(const Duration(milliseconds: 500));
    _helping = false;
    _helpEndedAt = DateTime.now();
    if (_active && mounted) {
      await _listen();
      _armHelp();
    }
  }

  Future<void> _toggle() async {
    if (_active) {
      _stop();
    } else {
      _active = true;
      _armHelp(); // counts from the tap, even if "listening" never arrives
      await _listen();
    }
  }

  void _stop() {
    _active = false;
    _helpTimer?.cancel();
    if (_speech.isListening) _speech.stop();
    setState(() => _listening = false);
  }

  void _finish() {
    final pct =
        _totalWords == 0 ? 0 : (_correctWords * 100 / _totalWords).round();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.reciteFinished, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.l10n.reciteAccuracy(pct),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22)),
            if (_helpCount > 0)
              Text(context.l10n.reciteHelpedWords(_helpCount),
                  style: TextStyle(color: Colors.orange.shade700)),
          ],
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

  void _skip() {
    // count unrecited words as missed, then move on
    setState(() => _states = [
          for (final s in _states) s == WordState.pending ? WordState.missed : s
        ]);
    _advance();
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _active = false;
    _helpTimer?.cancel();
    _speech.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(suraTitle(widget.sura),
            style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: _hideText
                ? context.l10n.reciteShowText
                : context.l10n.reciteHideText,
            icon: Icon(
                _hideText
                    ? Icons.visibility_rounded
                    : Icons.visibility_off_rounded,
                color: Colors.white),
            onPressed: () => setState(() => _hideText = !_hideText),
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
                    Text(
                        reciteHeader(context, widget.options,
                            _ayat[_i].verse.ayaNumber ?? 1, _i, _ayat.length),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.teal.shade800,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                              color: _listening
                                  ? Colors.teal
                                  : Colors.teal.shade100,
                              width: 2),
                        ),
                        child: Center(
                          child: SingleChildScrollView(child: _words()),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _error ?? (_partial.isEmpty ? " " : _partial),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color:
                              _error != null ? Colors.red : AppColors.subtle),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: _skip,
                          child: Text(context.l10n.reciteSkipAyah),
                        ),
                        const SizedBox(width: 24),
                        GestureDetector(
                          onTap: _ready ? _toggle : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: !_ready
                                  ? Colors.grey
                                  : _active
                                      ? Colors.red.shade400
                                      : _teal,
                              shape: BoxShape.circle,
                              boxShadow: [
                                if (_listening)
                                  BoxShadow(
                                      color: Colors.red.withOpacity(0.35),
                                      blurRadius: 24,
                                      spreadRadius: 6),
                              ],
                            ),
                            child: Icon(
                                _active
                                    ? Icons.stop_rounded
                                    : Icons.mic_rounded,
                                color: Colors.white,
                                size: 40),
                          ),
                        ),
                        const SizedBox(width: 96), // balances the skip button
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _words() {
    final a = _ayat[_i];
    return Wrap(
      alignment: WrapAlignment.center,
      textDirection: TextDirection.rtl, // Quran words flow right to left
      spacing: 8,
      runSpacing: 12,
      children: [
        for (var k = 0; k < a.display.length; k++)
          _word(
              a.display[k], k < _states.length ? _states[k] : WordState.pending,
              helped: _helped.contains(k)),
      ],
    );
  }

  Widget _word(String text, WordState s, {bool helped = false}) {
    final hidden = _hideText && s == WordState.pending;
    final color = helped && s == WordState.correct
        ? Colors.orange.shade700
        : switch (s) {
            WordState.correct => Colors.green.shade700,
            WordState.missed => Colors.red.shade600,
            WordState.pending => AppColors.text,
          };
    return hidden
        ? Container(
            width: 14.0 * text.length.clamp(2, 6),
            height: 28,
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              // hinted word still waiting for the reciter to say it
              color: helped ? AppColors.amberSoft : AppColors.tealSoft,
              borderRadius: BorderRadius.circular(8),
              border: helped ? Border.all(color: Colors.orange.shade300) : null,
            ),
            child: helped
                ? Icon(Icons.volume_up_rounded,
                    size: 18, color: Colors.orange.shade400)
                : null,
          )
        : Text(text,
            textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 26, height: 1.8, color: color));
  }
}
