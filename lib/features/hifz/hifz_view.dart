import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/audio/quran_player.dart';
import 'package:untitled/features/hifz/hifz_store.dart';
import 'package:untitled/features/hifz/srs.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart' show uiNum;
import 'package:untitled/features/recite/matcher.dart';
import 'package:untitled/features/recite/recite_view.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

class HifzView extends StatefulWidget {
  const HifzView({super.key});

  @override
  State<HifzView> createState() => _HifzViewState();
}

class _HifzViewState extends State<HifzView> {
  List<Sura> _suras = [];
  Map<int, ({int count, double strength})> _bySura = {};
  int _due = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final suras = await DBHelper.getSuras();
    final by = await HifzStore.bySura();
    final due = (await HifzStore.due()).length;
    if (!mounted) return;
    setState(() {
      _suras = suras;
      _bySura = by;
      _due = due;
      _loading = false;
    });
  }

  Future<void> _addSura() async {
    final picked = await showModalBottomSheet<(Sura, int, int)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _AddSheet(suras: _suras),
    );
    if (picked == null) return;
    final (sura, from, to) = picked;
    final verses = (await DBHelper.getVersesBySura(sura.number))
        .where((v) => (v.ayaNumber ?? 0) >= from && (v.ayaNumber ?? 0) <= to)
        .toList();
    final added = await HifzStore.add(verses);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(context.l10n.hifzAdded(added, suraTitle(sura)))));
    }
    _load();
  }

  Future<void> _startReview() async {
    final items = await HifzStore.due();
    if (!mounted || items.isEmpty) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => ReviewSession(items: items, suras: _suras)),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final memorized = _bySura.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(context.l10n.homeQuickHifzRecite,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                // memorizing and reciting share one home tile: reciting
                // is the big thing here, review sits under it
                _reciteHero(),
                const SizedBox(height: 12),
                _addCard(),
                const SizedBox(height: 12),
                _dueCard(),
                const SizedBox(height: 24),
                if (memorized.isEmpty)
                  _empty()
                else ...[
                  Text(context.l10n.hifzMine,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.heading)),
                  const SizedBox(height: 8),
                  for (final e in memorized) _suraTile(e.key, e.value),
                ],
              ],
            ),
    );
  }

  Widget _reciteHero() => Material(
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF004D40), Color(0xFF00897B)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: InkWell(
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ReciteStartView())),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.mic_rounded, color: _teal, size: 36),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.hifzHeroTitle,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(context.l10n.hifzHeroSub,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 15)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded,
                      color: Colors.white, size: 30),
                ],
              ),
            ),
          ),
        ),
      );

  /// Adding to memorize: as big as reciting, not a floating button.
  Widget _addCard() => Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: _addSura,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: _teal, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: AppColors.tealSoft, shape: BoxShape.circle),
                  child: const Icon(Icons.add_rounded, color: _teal, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.hifzAdd,
                          style: TextStyle(
                              color: AppColors.text,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(context.l10n.hifzAddTip,
                          style: TextStyle(
                              color: AppColors.subtle, fontSize: 15)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: _teal, size: 30),
              ],
            ),
          ),
        ),
      );

  /// Review: a card with a button when something is due, else one quiet line.
  Widget _dueCard() {
    if (_due == 0) {
      return Row(
        children: [
          Icon(Icons.check_circle_outline_rounded, color: AppColors.subtle),
          const SizedBox(width: 8),
          Expanded(
            child: Text(context.l10n.hifzNoneDue,
                style: TextStyle(color: AppColors.subtle)),
          ),
        ],
      );
    }
    return Card(
      elevation: 0,
      color: AppColors.surface,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.psychology_rounded, color: _teal, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Text(context.l10n.hifzDueToday(_due),
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _startReview,
              style: FilledButton.styleFrom(
                  backgroundColor: _teal, minimumSize: const Size(0, 48)),
              child: Text(context.l10n.hifzStartReview),
            ),
          ],
        ),
      ),
    );
  }

  Widget _empty() => Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Column(
          children: [
            Icon(Icons.menu_book_rounded,
                size: 64, color: Colors.teal.shade100),
            const SizedBox(height: 8),
            Text(context.l10n.hifzEmpty,
                style: TextStyle(color: AppColors.subtle, fontSize: 16)),
          ],
        ),
      );

  Widget _suraTile(int number, ({int count, double strength}) info) {
    final sura = _suras.firstWhere((s) => s.number == number);
    return Card(
      elevation: 0,
      color: AppColors.surface,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        title: Text(suraTitle(sura)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.hifzProgress(info.count, sura.ayahs)),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: info.strength,
                minHeight: 6,
                backgroundColor: AppColors.tealSoft,
                color: Colors.teal,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // straight to reciting this sura, no sura list in between
            IconButton(
              tooltip: context.l10n.reciteSetupTitle(suraTitle(sura)),
              icon: const Icon(Icons.mic_rounded, color: _teal),
              onPressed: () => openReciteSetup(context, sura),
            ),
            PopupMenuButton<String>(
              onSelected: (_) async {
                await HifzStore.removeSura(number);
                _load();
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                    value: 'remove', child: Text(context.l10n.hifzRemove)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AddSheet extends StatefulWidget {
  final List<Sura> suras;
  const _AddSheet({required this.suras});

  @override
  State<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<_AddSheet> {
  Sura? _sura;
  RangeValues _range = const RangeValues(1, 1);
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final list = widget.suras
        .where((s) =>
            _q.isEmpty ||
            s.name.contains(_q) ||
            s.englishName.toLowerCase().contains(_q.toLowerCase()) ||
            '${s.number}' == _q)
        .toList();
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom, top: 12),
        child: SizedBox(
          // shrink with the keyboard so the sheet never climbs past the top
          height: (MediaQuery.of(context).size.height -
                  MediaQuery.of(context).viewInsets.bottom) *
              0.8,
          child: _sura == null ? _pickSura(list) : _pickRange(_sura!),
        ),
      ),
    );
  }

  Widget _pickSura(List<Sura> list) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: context.l10n.hifzSearchSura),
              onChanged: (v) => setState(() => _q = v.trim()),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                for (final s in list)
                  ListTile(
                    leading: Text("${s.number}"),
                    title: Text(suraTitle(s)),
                    subtitle: Text(context.l10n.reciteAyahCount(s.ayahs)),
                    onTap: () => setState(() {
                      _sura = s;
                      _range = RangeValues(1, s.ayahs.toDouble());
                    }),
                  ),
              ],
            ),
          ),
        ],
      );

  Widget _pickRange(Sura s) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  // points left in both directions, as in the Arabic UI
                  icon: Icon(Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_forward_rounded
                      : Icons.arrow_back_rounded),
                  onPressed: () => setState(() => _sura = null),
                ),
                Text(suraTitle(s),
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 24),
            Text(
                context.l10n
                    .hifzRange(_range.start.round(), _range.end.round()),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18)),
            if (s.ayahs > 1)
              RangeSlider(
                values: _range,
                min: 1,
                max: s.ayahs.toDouble(),
                divisions: s.ayahs - 1,
                onChanged: (v) => setState(() => _range = v),
              ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pop(
                  context, (s, _range.start.round(), _range.end.round())),
              style: ElevatedButton.styleFrom(
                backgroundColor: _teal,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 52),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(
                  context.l10n.hifzAddCount(
                      _range.end.round() - _range.start.round() + 1)),
            ),
          ],
        ),
      );
}

class ReviewSession extends StatefulWidget {
  final List<(SrsCard, Verse)> items;
  final List<Sura> suras; // for sura names in the UI language
  const ReviewSession({super.key, required this.items, this.suras = const []});

  @override
  State<ReviewSession> createState() => _ReviewSessionState();
}

class _ReviewSessionState extends State<ReviewSession> {
  late final List<(SrsCard, Verse)> _queue = [...widget.items];
  int _i = 0;
  bool _revealed = false;
  bool _hint = false;
  Verse? _prev;
  int _again = 0;

  // "Recite it": on-device recognition (free, no network), then a grade
  // suggestion from how many words matched; the reader still picks.
  final _speech = SpeechToText();
  String? _localeId;
  bool _listening = false;
  String _heard = '';
  ({int ok, int total})? _score;
  Grade? _suggest;

  @override
  void dispose() {
    _speech.cancel();
    super.dispose();
  }

  Future<void> _recite() async {
    if (_listening) return _judge(); // tapped again: done
    final ok = await _speech.initialize(onStatus: (s) {
      if ((s == 'done' || s == 'notListening') && _listening) _judge();
    });
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.reciteSpeechUnavailable)));
      return;
    }
    _localeId ??= (await _speech.locales())
        .map((l) => l.localeId)
        .firstWhere((id) => id.startsWith('ar'), orElse: () => 'ar_SA');
    setState(() {
      _listening = true;
      _heard = '';
    });
    await _speech.listen(
      onResult: (r) {
        if (!mounted || !_listening) return;
        setState(() => _heard = r.recognizedWords);
        if (r.finalResult) _judge();
      },
      listenOptions: SpeechListenOptions(
        localeId: _localeId,
        listenMode: ListenMode.dictation,
        partialResults: true,
        cancelOnError: true,
        pauseFor: const Duration(seconds: 4),
        listenFor: const Duration(minutes: 2),
      ),
    );
  }

  void _judge() {
    if (!_listening) return;
    _listening = false;
    _speech.stop();
    final expected = tokens(_queue[_i].$2.text);
    final ok = align(expected, tokens(_heard))
        .where((s) => s == WordState.correct)
        .length;
    final share = expected.isEmpty ? 0.0 : ok / expected.length;
    setState(() {
      _score = (ok: ok, total: expected.length);
      _suggest = share >= 1
          ? (_hint ? Grade.hard : Grade.good)
          : share >= 0.7
              ? Grade.hard
              : Grade.again;
      _revealed = true;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadPrev();
  }

  Future<void> _loadPrev() async {
    final v = _queue[_i].$2;
    final p = (v.ayaNumber ?? 1) > 1 ? await DBHelper.getVerseById(v.id - 1) : null;
    if (mounted) setState(() => _prev = p);
  }

  Future<void> _grade(Grade g) async {
    final (card, verse) = _queue[_i];
    await HifzStore.save(review(card, g, DateTime.now()));
    if (g == Grade.again) {
      _again++;
      _queue.add((card, verse)); // see it again this session
    }
    if (_i + 1 >= _queue.length) {
      if (mounted) _finish();
      return;
    }
    setState(() {
      _i++;
      _revealed = false;
      _hint = false;
      _prev = null;
      _score = null;
      _suggest = null;
      _heard = '';
    });
    _loadPrev();
  }

  void _finish() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(context.l10n.hifzReviewDone, textAlign: TextAlign.center),
        content: Text(
          context.l10n.hifzReviewSummary(widget.items.length, _again),
          textAlign: TextAlign.center,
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
  Widget build(BuildContext context) {
    final verse = _queue[_i].$2;
    final sura = widget.suras.where((s) => s.number == verse.sura).firstOrNull;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(context.l10n.hifzCounter(_i + 1, _queue.length),
            style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: _i / _queue.length,
            backgroundColor: Colors.white24,
            color: const Color(0xFFFFB300),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                  context.l10n.hifzVerseRef(
                      sura == null ? verse.suraName ?? '' : suraTitle(sura),
                      '${verse.ayaNumber}'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.heading,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              if (_prev != null)
                Text(
                  _prev!.text,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(fontFamily: AppSettings.instance.quranFont, 
                      fontSize: 20, height: 1.9, color: AppColors.subtle),
                ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.teal.shade100, width: 2),
                  ),
                  child: Center(
                    child: SingleChildScrollView(
                      child: _revealed
                          ? Text(verse.text,
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              style: TextStyle(fontFamily: AppSettings.instance.quranFont, fontSize: 26, height: 2))
                          : _hint
                              ? Text(openingHint(verse.text),
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                      fontFamily: AppSettings.instance.quranFont,
                                      fontSize: 26,
                                      height: 2,
                                      color: Colors.teal.shade700))
                              : Column(
                                  children: [
                                    Icon(Icons.visibility_off_rounded,
                                        size: 48, color: Colors.teal.shade100),
                                    const SizedBox(height: 8),
                                    Text(
                                      _prev == null
                                          ? context.l10n.hifzRecallPrompt
                                          : context.l10n.hifzNextAyahPrompt,
                                      style: TextStyle(
                                          fontSize: 18,
                                          color: AppColors.subtle),
                                    ),
                                  ],
                                ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (!_revealed) ...[
                ElevatedButton.icon(
                  onPressed: _recite,
                  icon: Icon(_listening ? Icons.stop_rounded : Icons.mic_rounded),
                  label: Text(_listening
                      ? (_heard.isEmpty ? context.l10n.hifzListeningTap : _heard)
                      : context.l10n.hifzRecite,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _listening ? Colors.red.shade400 : AppColors.tealSoft,
                    foregroundColor: _listening ? Colors.white : AppColors.heading,
                    minimumSize: const Size(0, 52),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _hint || _listening
                        ? null
                        : () => setState(() => _hint = true),
                        icon: const Icon(Icons.lightbulb_outline_rounded),
                        label: Text(context.l10n.hifzHint),
                        style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 52)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: () => setState(() => _revealed = true),
                        icon: const Icon(Icons.visibility_rounded),
                        label: Text(context.l10n.hifzReveal),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _teal,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 52),
                        ),
                      ),
                    ),
                  ],
                ),
              ] else ...[
                if (_score != null)
                  Text(
                      context.l10n.hifzHeardScore(
                          uiNum(_score!.ok), uiNum(_score!.total)),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.subtle)),
                TextButton.icon(
                  onPressed: () => QuranPlayer.instance.play([verse]),
                  icon: const Icon(Icons.volume_up_rounded),
                  label: Text(context.l10n.hifzListen),
                ),
                Row(
                  children: [
                    _gradeBtn(context.l10n.hifzGradeAgain, Grade.again,
                        Colors.red.shade400),
                    _gradeBtn(context.l10n.hifzGradeHard, Grade.hard,
                        Colors.orange.shade600),
                    _gradeBtn(
                        context.l10n.hifzGradeGood, Grade.good, Colors.teal),
                    _gradeBtn(context.l10n.hifzGradeEasy, Grade.easy,
                        Colors.green.shade600),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _gradeBtn(String label, Grade g, Color c) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: ElevatedButton(
            onPressed: () => _grade(g),
            style: ElevatedButton.styleFrom(
              backgroundColor: c,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 52),
              padding: EdgeInsets.zero,
              // the grade suggested from the recitation
              side: _suggest == g
                  ? BorderSide(color: AppColors.text, width: 3)
                  : null,
            ),
            child: Text(_suggest == g ? '✓ $label' : label),
          ),
        ),
      );
}
