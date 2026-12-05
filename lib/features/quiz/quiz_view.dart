import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/data/model/sura.dart';
import 'package:untitled/features/quiz/quiz.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);

class QuizView extends StatefulWidget {
  const QuizView({super.key});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  List<Sura> _suras = [];
  bool _hasMemorized = false;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final suras = await DBHelper.getSuras();
    final mem = await DBHelper.getVersesWithNames(memorizedOnly: true);
    final best = (await SharedPreferences.getInstance()).getInt('quiz_best') ?? 0;
    if (mounted) {
      setState(() {
        _suras = suras;
        _hasMemorized = mem.length >= 8;
        _best = best;
      });
    }
  }

  Map<int, String> get _names => {for (final s in _suras) s.number: suraTitle(s)};

  Future<void> _start(Future<List<Verse>> poolF, String title) async {
    final names = _names;
    final qs = buildQuiz(await poolF, names: names);
    if (!mounted) return;
    if (qs.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.quizNotEnough)));
      return;
    }
    await Navigator.push(context,
        MaterialPageRoute(builder: (_) => _QuizRound(title: title, qs: qs, names: names)));
    _load();
  }

  Future<void> _pickSura() async {
    final s = await showModalBottomSheet<Sura>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (_, c) => ListView(
          controller: c,
          children: [
            for (final s in _suras.where((s) => s.ayahs >= 6))
              ListTile(
                leading: Text("${s.number}"),
                title: Text(suraTitle(s)),
                onTap: () => Navigator.pop(context, s),
              ),
          ],
        ),
      ),
    );
    if (s != null) {
      _start(DBHelper.getVersesWithNames(suras: [s.number]), suraTitle(s));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(context.l10n.quizTitle,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(Icons.quiz_rounded, size: 72, color: Colors.teal.shade200),
          const SizedBox(height: 8),
          Text(
            context.l10n.quizIntro,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          if (_best > 0)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(context.l10n.quizBest(_best),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFFFA000))),
            ),
          const SizedBox(height: 24),
          if (_hasMemorized)
            _option(Icons.psychology_rounded, context.l10n.quizFromMine,
                context.l10n.quizFromMineDesc,
                () => _start(DBHelper.getVersesWithNames(memorizedOnly: true),
                    context.l10n.hifzMine)),
          _option(Icons.menu_book_rounded, context.l10n.quizOneSura,
              context.l10n.quizOneSuraDesc, _pickSura),
          _option(Icons.auto_awesome_rounded, context.l10n.quizJuzAmma,
              context.l10n.quizJuzAmmaDesc,
              () => _start(
                  DBHelper.getVersesWithNames(
                      suras: [for (var i = 78; i <= 114; i++) i]),
                  context.l10n.quizJuzAmma)),
          _option(Icons.public_rounded, context.l10n.quizWhole,
              context.l10n.quizWholeDesc,
              () => _start(
                  DBHelper.getVersesWithNames(), context.l10n.quizWhole)),
        ],
      ),
    );
  }

  Widget _option(IconData icon, String title, String sub, VoidCallback onTap) {
    return Card(
      elevation: 0,
      color: AppColors.surface,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: AppColors.tealSoft,
          child: Icon(icon, color: _teal),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}

class _QuizRound extends StatefulWidget {
  final String title;
  final List<Question> qs;
  final Map<int, String> names;
  const _QuizRound({required this.title, required this.qs, required this.names});

  @override
  State<_QuizRound> createState() => _QuizRoundState();
}

class _QuizRoundState extends State<_QuizRound> {
  int _i = 0;
  int? _picked;
  int _score = 0;

  void _pick(int i) {
    if (_picked != null) return;
    final right = i == widget.qs[_i].answer;
    setState(() {
      _picked = i;
      if (right) _score++;
    });
    // the result is only shown in colour and an icon
    SemanticsService.sendAnnouncement(
        View.of(context),
        right ? context.l10n.a11yCorrect : context.l10n.a11yWrong,
        Directionality.of(context));
  }

  Future<void> _next() async {
    if (_i + 1 < widget.qs.length) {
      setState(() {
        _i++;
        _picked = null;
      });
      return;
    }
    final p = await SharedPreferences.getInstance();
    final total = widget.qs.length;
    final normalized = (_score * 10 / total).round();
    if (normalized > (p.getInt('quiz_best') ?? 0)) {
      await p.setInt('quiz_best', normalized);
    }
    if (!mounted) return;
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(
            _score == total ? context.l10n.quizPerfect : context.l10n.quizOver,
            textAlign: TextAlign.center),
        content: Text(context.l10n.quizScore(_score, total),
            textAlign: TextAlign.center, style: const TextStyle(fontSize: 22)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(context.l10n.reciteOk)),
        ],
      ),
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.qs[_i];
    final isText = q.type != QuizType.whichSura;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(context.l10n.quizRoundTitle(widget.title, _i + 1, widget.qs.length),
            style: const TextStyle(color: Colors.white, fontSize: 16)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: _i / widget.qs.length,
            backgroundColor: Colors.white24,
            color: const Color(0xFFFFB300),
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
                switch (q.type) {
                  QuizType.complete => context.l10n.quizCompleteAyah,
                  QuizType.next => context.l10n.hifzNextAyahPrompt,
                  QuizType.whichSura => context.l10n.quizWhichSura,
                },
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.heading)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.tealSoft, width: 2),
              ),
              child: Text(q.prompt,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl, // Quran text
                  style: TextStyle(fontFamily: AppSettings.instance.quranFont, fontSize: 22, height: 1.9, color: AppColors.text)),
            ),
            const SizedBox(height: 20),
            for (var i = 0; i < q.options.length; i++) _optionTile(q, i, isText),
            if (_picked != null) ...[
              const SizedBox(height: 8),
              if (q.type != QuizType.whichSura)
                Text(
                    context.l10n.hifzVerseRef(
                        widget.names[q.verse.sura] ?? q.verse.suraName ?? '',
                        '${q.verse.ayaNumber}'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.subtle)),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 52),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                    _i + 1 < widget.qs.length
                        ? context.l10n.quizNextQuestion
                        : context.l10n.quizResult),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _optionTile(Question q, int i, bool isText) {
    Color border = AppColors.border;
    Color? fill;
    IconData? icon;
    String? verdict;
    if (_picked != null) {
      if (i == q.answer) {
        border = AppColors.success;
        fill = AppColors.successSoft;
        icon = Icons.check_circle_rounded;
        verdict = context.l10n.a11yCorrect;
      } else if (i == _picked) {
        border = AppColors.danger;
        fill = AppColors.dangerSoft;
        icon = Icons.cancel_rounded;
        verdict = context.l10n.a11yWrong;
      }
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Semantics(
        button: true,
        selected: i == _picked,
        child: InkWell(
        onTap: () => _pick(i),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: fill ?? AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: 1.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  q.options[i],
                  // ayah options are Quran text; sura names follow the UI
                  textDirection: isText ? TextDirection.rtl : null,
                  maxLines: isText ? 3 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontFamily: isText ? AppSettings.instance.quranFont : null,
                      fontSize: isText ? 18 : 17, height: 1.8, color: AppColors.text),
                ),
              ),
              if (icon != null)
                Icon(icon, color: border, semanticLabel: verdict),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
