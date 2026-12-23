import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/l10n/l10n.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/Koran/data/model/ayah.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/sura_view_deatils.dart';
import 'package:untitled/features/audio/downloads_view.dart';
import 'package:untitled/features/seerah/seerah_data.dart';
import 'package:untitled/features/seerah/seerah_map.dart';
import 'package:untitled/features/seerah/seerah_scene.dart';
import 'package:untitled/features/seerah/seerah_search.dart';
import 'package:untitled/features/seerah/seerah_ui.dart';

double stageDone(SeerahStage st) =>
    st.events.where((e) => SeerahProgress.read.contains(e.id)).length / st.events.length;

/// The stage the reader is on: the last opened event's, else the first
/// unfinished one.
SeerahStage currentStage(Seerah s) {
  final last = s.lastOpened;
  if (last != null && stageDone(s.stages[last.stageIndex]) < 1) {
    return s.stages[last.stageIndex];
  }
  return s.stages.firstWhere((st) => stageDone(st) < 1, orElse: () => s.stages.last);
}

SeerahEvent nextToRead(Seerah s) =>
    s.lastOpened ??
    s.ordered.firstWhere((e) => !SeerahProgress.read.contains(e.id),
        orElse: () => s.ordered.first);

Future<void> openEvent(BuildContext context, Seerah s, SeerahEvent e) async {
  await SeerahProgress.open(s, e.id);
  if (!context.mounted) return;
  await Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => SeerahEventView(s, e)));
}

// ─────────────────────────────── Library ───────────────────────────────

/// «المكتبة»: the home tile. The Seerah, the Prophets, the Companions.
class SeerahLibraryView extends StatefulWidget {
  const SeerahLibraryView({super.key});
  @override
  State<SeerahLibraryView> createState() => _SeerahLibraryViewState();
}

class _SeerahLibraryViewState extends State<SeerahLibraryView> {
  Seerah? s;
  List<Seerah> others = const []; // the Prophets, the Companions
  String q = '';
  late final search = SeerahSearch(s!);
  // ponytail: these get the on-device search only; the AI prompt and its
  // catalog are the Seerah's
  late final otherSearch = [for (final b in others) (b, SeerahSearch(b))];
  List<SeerahEvent>? aiHits;
  bool aiBusy = false;
  Timer? _wait;

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  void _query(String v) {
    setState(() {
      q = v.trim();
      aiHits = null;
    });
    _wait?.cancel();
    if (!SeerahSearch.aiEnabled || q.length < 3) return;
    _wait = Timer(const Duration(milliseconds: 700), () async {
      final asked = q;
      setState(() => aiBusy = true);
      List<SeerahEvent>? hits;
      try {
        hits = await search.ai(asked);
      } catch (_) {} // offline or no quota: the local results stand
      if (!mounted || asked != q) return;
      setState(() {
        aiBusy = false;
        aiHits = hits;
      });
    });
  }

  @override
  void initState() {
    super.initState();
    () async {
      await SeerahProgress.load();
      final d = await Seerah.load();
      final o = [await Seerah.load('prophets'), await Seerah.load('sahaba')];
      if (mounted) {
        setState(() {
          s = d;
          others = o;
        });
      }
    }();
  }

  Future<void> go(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = this.s;
    return SeerahRtl(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(title: const Text('المكتبة')),
        body: s == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 32), children: [
                // other UI languages: say so in theirs, in their direction
                if (!AppSettings.instance.isArabic)
                  Directionality(
                    textDirection: AppSettings.instance.locale.languageCode == 'ur'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(children: [
                        Icon(Icons.translate_rounded, color: AppColors.subtle),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(context.l10n.seerahArabicOnly,
                                style: TextStyle(
                                    fontFamily: null, color: AppColors.subtle))),
                      ]),
                    ),
                  ),
                TextField(
                  onChanged: _query,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'اسأل أو ابحث: أول من أسلم، الهجرة…',
                    prefixIcon: const Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.border)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.border)),
                  ),
                ),
                const SizedBox(height: 14),
                if (q.isNotEmpty)
                  ..._results(s)
                else ...[
                  _continue(s),
                  const SizedBox(height: 18),
                  sectionTitle('الأقسام'),
                  _section(
                      icon: Icons.mosque_rounded,
                      title: 'السيرة النبوية',
                      sub: '${arDigits(s.stages.length)} مرحلة • ${arDigits(s.ordered.length)} حدثًا',
                      progress: s.done,
                      onTap: () => go(SeerahPathView(s))),
                  for (final b in others)
                    _section(
                        icon: b.id == 'sahaba'
                            ? Icons.stars_rounded // no figures of people
                            : Icons.auto_stories_rounded,
                        title: b.name,
                        sub: '${arDigits(b.stages.length)} ${b.stagesWord}'
                            ' • ${arDigits(b.ordered.length)} حدثًا',
                        progress: b.done,
                        onTap: () => go(SeerahPathView(b))),
                  const SizedBox(height: 18),
                  SCard(
                    color: SC.sand,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Icon(Icons.menu_book_rounded, color: SC.sandText),
                        const SizedBox(width: 8),
                        Text('عن المحتوى',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16, color: SC.sandText)),
                      ]),
                      const SizedBox(height: 8),
                      Text(
                          'السيرة وقصص الأنبياء ملخّصة من «${s.bookTitle}» لـ${s.bookAuthor}، '
                          'وسير الصحابة من «سير أعلام النبلاء» للذهبي، والخلفاء الراشدون من '
                          '«البداية والنهاية» و«أسد الغابة» لابن الأثير، بلا إضافة. '
                          'كل بطاقة عليها درجتها كما قالها المؤلف، ومعها النص الأصلي ورابط الفصل. '
                          'ما ضعّفه المؤلف لم يُذكر.',
                          style: TextStyle(fontSize: 14, height: 1.8, color: SC.sandText)),
                      ChapterLink(SourceChapter(s.bookTitle, s.bookUrl, const {})),
                    ]),
                  ),
                  const SizedBox(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.download_rounded, color: SC.teal),
                    title: const Text('تنزيلات التلاوة'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => go(const DownloadsView()),
                  ),
                ],
              ]),
      ),
    );
  }

  Iterable<Widget> _results(Seerah s) {
    final local = search.local(q);
    final other = [
      for (final (b, search) in otherSearch)
        for (final e in search.local(q))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _EventTile(b, e, onBack: () => setState(() {})),
          )
    ];
    final hits = [...?aiHits, ...local.where((e) => !(aiHits?.contains(e) ?? false))];
    if (aiBusy) {
      return [
        const LinearProgressIndicator(minHeight: 2),
        const SizedBox(height: 8),
        for (final e in local)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _EventTile(s, e, onBack: () => setState(() {})),
          ),
        ...other,
      ];
    }
    if (hits.isEmpty && other.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(32),
          child: Text('لا نتائج', textAlign: TextAlign.center, style: TextStyle(color: AppColors.subtle)),
        )
      ];
    }
    return [
      for (final e in hits)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: _EventTile(s, e, onBack: () => setState(() {})),
        ),
      ...other,
    ];
  }

  Widget _continue(Seerah s) {
    final e = nextToRead(s);
    final st = s.stages[e.stageIndex];
    final started = s.lastOpened != null;
    return Material(
      color: SC.teal,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () async {
          await openEvent(context, s, e);
          if (mounted) setState(() {});
        },
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(started ? 'تابع القراءة' : 'ابدأ السيرة',
                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 2),
                Text(e.title,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text('المرحلة ${arDigits(st.index + 1)} • ${st.title}',
                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                      value: s.done,
                      minHeight: 6,
                      color: SC.amber,
                      backgroundColor: Colors.white24),
                ),
              ]),
            ),
            const SizedBox(width: 14),
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(color: SC.amber, shape: BoxShape.circle),
              child: const Icon(Icons.play_arrow_rounded, color: SC.onAmber, size: 32),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _section(
      {required IconData icon,
      required String title,
      required String sub,
      double? progress,
      VoidCallback? onTap}) {
    final on = onTap != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SCard(
        onTap: onTap,
        child: Opacity(
          opacity: on ? 1 : .6,
          child: Row(children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  color: on ? SC.tealSoft : SC.sand, borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: on ? SC.tealDeep : SC.sandText, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                Text(sub, style: TextStyle(fontSize: 13, color: AppColors.subtle)),
                if (progress != null) ...[
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 5,
                            color: SC.teal,
                            backgroundColor: SC.tealSoft),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('\u2066${(progress * 100).round()}%\u2069',
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold, color: SC.tealDeep)),
                  ]),
                ],
              ]),
            ),
            if (on) const Icon(Icons.chevron_right_rounded),
          ]),
        ),
      ),
    );
  }
}

// ──────────────────────────────── Path ────────────────────────────────

class SeerahPathView extends StatefulWidget {
  final Seerah s;
  const SeerahPathView(this.s, {super.key});
  @override
  State<SeerahPathView> createState() => _SeerahPathViewState();
}

class _SeerahPathViewState extends State<SeerahPathView> {

  Future<void> go(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    final doneStages = s.stages.where((st) => stageDone(st) == 1).length;
    final pct = s.done;
    final cur = currentStage(s);
    return SeerahRtl(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          // start-aligned: centered, the two lines ran into «الأماكن»
          centerTitle: false,
          title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(s.tagline, style: const TextStyle(fontSize: 13)),
          ]),
          actions: [
            if (s.isSeerah)
            // the path is "when"; the map is "where": its own page, so
            // Back comes back here
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              onPressed: () => go(SeerahMapView(s, initial: nextToRead(s))),
              icon: const Icon(Icons.place_rounded),
              label: const Text('الأماكن'),
            ),
            const SizedBox(width: 4),
          ],
        ),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Row(children: [
              _Ring(pct),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('أنت الآن عند', style: TextStyle(fontSize: 13, color: AppColors.subtle)),
                  Text('${s.stageWord} ${arDigits(cur.index + 1)}: ${cur.title}',
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  Text(
                      'أتممت ${arDigits(doneStages)} من ${arDigits(s.stages.length)} ${s.stagesWord}',
                      style: TextStyle(fontSize: 13, color: AppColors.subtle)),
                ]),
              ),
            ]),
          ),
          Expanded(
            child: _PathRoad(s, cur, onStage: (st) => go(SeerahStageView(s, st))),
          ),
          Material(
              color: SC.teal,
              child: InkWell(
                onTap: () async {
                  await openEvent(context, s, nextToRead(s));
                  if (mounted) setState(() {});
                },
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    child: Row(children: [
                      const Icon(Icons.play_circle_fill_rounded, color: SC.amber, size: 30),
                      const SizedBox(width: 10),
                      const Text('تابع من حيث توقفت',
                          style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(nextToRead(s).title,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                      const Icon(Icons.chevron_right_rounded, color: Colors.white),
                    ]),
                  ),
                ),
              ),
            ),
        ]),
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  final double v;
  const _Ring(this.v);
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 60,
        height: 60,
        child: Stack(fit: StackFit.expand, children: [
          CircularProgressIndicator(
              value: v, strokeWidth: 6, color: SC.teal, backgroundColor: SC.tealSoft,
              strokeCap: StrokeCap.round),
          Center(
            child: Text('\u2066${(v * 100).round()}%\u2069',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: SC.teal)),
          ),
        ]),
      );
}

/// The winding desert road with one station per stage.
class _PathRoad extends StatelessWidget {
  final Seerah s;
  final SeerahStage cur;
  final ValueChanged<SeerahStage> onStage;
  const _PathRoad(this.s, this.cur, {required this.onStage});

  static const _gap = 96.0, _top = 70.0;

  @override
  Widget build(BuildContext context) {
    // a pill opens each era: Makkan and Madinan in the Seerah, the groups of
    // Companions (the Prophets have none: no pills, no gap)
    final starts = [
      for (final (i, st) in s.stages.indexed)
        if (st.era.isNotEmpty && (i == 0 || s.stages[i - 1].era != st.era)) i
    ];
    double y(int i) =>
        (starts.isEmpty ? 50 : _top) +
        i * _gap +
        64 * starts.where((f) => f > 0 && f <= i).length;
    final h = y(s.stages.length - 1) + 110;
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      // RTL: the first station sits on the right
      double x(int i) => i.isEven ? w * .68 : w * .30;
      final pts = [for (var i = 0; i < s.stages.length; i++) Offset(x(i), y(i))];
      return SingleChildScrollView(
        child: SizedBox(
          height: h,
          child: Stack(children: [
            Positioned.fill(
                child: CustomPaint(painter: _RoadPainter(pts, cur.index))),
            for (final i in starts)
              _era(
                  switch (s.stages[i].era) {
                    'makki' => 'في مكة • قبل الهجرة',
                    'madani' => 'في المدينة • بعد الهجرة',
                    final group => group,
                  },
                  i == 0 ? 14 : y(i) - 70,
                  w),
            for (final st in s.stages) ..._station(context, st, pts[st.index], w),
          ]),
        ),
      );
    });
  }

  Widget _era(String t, double top, double w) => Positioned(
        top: top,
        left: 0,
        right: 0,
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(color: SC.pill, borderRadius: BorderRadius.circular(20)),
            child: Text(t,
                style: const TextStyle(
                    color: Color(0xFFFBF5E8), fontSize: 13, fontWeight: FontWeight.bold)),
          ),
        ),
      );

  List<Widget> _station(BuildContext context, SeerahStage st, Offset p, double w) {
    final done = stageDone(st) == 1, isCur = st == cur;
    final r = isCur ? 32.0 : 24.0;
    final right = st.index.isEven;
    final labelW = w * .42;
    return [
      Positioned(
        left: p.dx - r,
        top: p.dy - r,
        width: r * 2,
        height: r * 2,
        child: Semantics(
          button: true,
          label: st.title,
          child: GestureDetector(
            onTap: () => onStage(st),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCur ? SC.amber : done ? SC.teal : SC.sand,
                border: Border.all(
                    color: isCur ? Colors.white : done ? SC.teal : SC.sandLine,
                    width: isCur ? 4 : 2.5),
                boxShadow: isCur
                    ? [BoxShadow(color: SC.amber.withOpacity(.45), blurRadius: 14)]
                    : null,
              ),
              alignment: Alignment.center,
              child: isCur
                  ? const Icon(Icons.flag_rounded, color: SC.onAmber, size: 28)
                  : done
                      ? const Icon(Icons.check_rounded, color: Colors.white, size: 24)
                      : Text(arDigits(st.index + 1),
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: SC.sandText, fontSize: 16)),
            ),
          ),
        ),
      ),
      Positioned(
        top: p.dy - 24,
        left: right ? p.dx - r - 10 - labelW : p.dx + r + 10,
        width: labelW,
        child: GestureDetector(
          onTap: () => onStage(st),
          child: Column(
            crossAxisAlignment: right ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              if (isCur)
                Container(
                  margin: const EdgeInsets.only(bottom: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
                  decoration: BoxDecoration(
                      color: SC.amber, borderRadius: BorderRadius.circular(8)),
                  child: const Text('أنت هنا',
                      style: TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold, color: SC.onAmber)),
                ),
              Text(st.title,
                  textAlign: right ? TextAlign.left : TextAlign.right,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: done || isCur ? AppColors.text : SC.sandText)),
              Text(st.years,
                  textAlign: right ? TextAlign.left : TextAlign.right,
                  style: TextStyle(fontSize: 12, color: SC.sandText)),
            ],
          ),
        ),
      ),
    ];
  }
}

class _RoadPainter extends CustomPainter {
  final List<Offset> pts;
  final int cur;
  _RoadPainter(this.pts, this.cur);

  Path _path(int from, int to) {
    final p = Path()..moveTo(pts[from].dx, pts[from].dy);
    for (var i = from + 1; i <= to; i++) {
      final a = pts[i - 1], b = pts[i];
      final my = (a.dy + b.dy) / 2;
      p.cubicTo(a.dx, my, b.dx, my, b.dx, b.dy);
    }
    return p;
  }

  @override
  void paint(Canvas c, Size s) {
    c.drawRect(Offset.zero & s, Paint()..color = SC.sand);
    final dune = Paint()..color = SC.dune;
    for (var y = 120.0; y < s.height; y += 260) {
      c.drawOval(Rect.fromCenter(center: Offset(s.width * .1, y), width: 220, height: 70), dune);
      c.drawOval(
          Rect.fromCenter(center: Offset(s.width * .95, y + 130), width: 240, height: 80), dune);
    }
    final all = _path(0, pts.length - 1);
    c.drawPath(
        all,
        Paint()
          ..color = SC.road
          ..style = PaintingStyle.stroke
          ..strokeWidth = 22
          ..strokeCap = StrokeCap.round);
    // dashed centre line for the road ahead
    final dash = Paint()
      ..color = SC.sandLine
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    for (final m in _path(cur, pts.length - 1).computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 14) {
        c.drawPath(m.extractPath(d, math.min(d + 7, m.length)), dash);
      }
    }
    if (cur > 0) {
      c.drawPath(
          _path(0, cur),
          Paint()
            ..color = SC.teal
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round);
    }
  }

  @override
  bool shouldRepaint(_RoadPainter o) => o.cur != cur || o.pts != pts;
}

// ──────────────────────────────── Stage ────────────────────────────────

class SeerahStageView extends StatefulWidget {
  final Seerah s;
  final SeerahStage st;
  const SeerahStageView(this.s, this.st, {super.key});
  @override
  State<SeerahStageView> createState() => _SeerahStageViewState();
}

class _SeerahStageViewState extends State<SeerahStageView> {
  EventKind? filter;

  @override
  Widget build(BuildContext context) {
    final st = widget.st;
    final list = st.events.where((e) => filter == null || e.kind == filter).toList();
    final count = {for (final k in EventKind.values) k: st.events.where((e) => e.kind == k).length};
    return SeerahRtl(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(title: Text('${widget.s.stageWord} ${arDigits(st.index + 1)} من ${arDigits(widget.s.stages.length)}')),
        body: ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 32), children: [
          Text(st.title, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.heading)),
          Text('${st.years} • ${arDigits(st.events.length)} أحداث',
              style: TextStyle(fontSize: 14, color: AppColors.subtle)),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
                value: stageDone(st), minHeight: 6, color: SC.teal, backgroundColor: SC.tealSoft),
          ),
          const SizedBox(height: 14),
          // a filter only when the stage mixes kinds: "all 7 / events 7"
          // said the same thing twice
          if (count.values.where((n) => n > 0).length > 1) ...[
            Wrap(spacing: 8, runSpacing: 8, children: [
              _chip('الكل', st.events.length, null),
              if (count[EventKind.ghazwa]! > 0) _chip('الغزوات', count[EventKind.ghazwa]!, EventKind.ghazwa),
              if (count[EventKind.sariyya]! > 0) _chip('السرايا', count[EventKind.sariyya]!, EventKind.sariyya),
              if (count[EventKind.event]! > 0) _chip('أحداث أخرى', count[EventKind.event]!, EventKind.event),
            ]),
            const SizedBox(height: 16),
          ] else
            const SizedBox(height: 6),
          for (final (i, e) in list.indexed) ...[
            if (widget.s.isSeerah && (i == 0 || list[i - 1].year != e.year))
              Padding(
                padding: const EdgeInsets.only(bottom: 8, top: 4),
                child: Text(e.year < 0 ? 'قبل الهجرة' : 'السنة ${arDigits(e.year)} للهجرة',
                    style: TextStyle(fontWeight: FontWeight.bold, color: SC.sandText, fontSize: 14)),
              ),
            _TimelineRow(widget.s, e,
                last: i == list.length - 1, onBack: () => setState(() {})),
          ],
          if (widget.s.stages.length > st.index + 1) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
              onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(
                  builder: (_) => SeerahStageView(widget.s, widget.s.stages[st.index + 1]))),
              icon: const Icon(Icons.arrow_forward_rounded),
              iconAlignment: IconAlignment.end,
              label: Text('${widget.s.stageWord} التالية: ${widget.s.stages[st.index + 1].title}'),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _chip(String t, int n, EventKind? k) => ChoiceChip(
        label: Text('$t ${arDigits(n)}'),
        selected: filter == k,
        selectedColor: SC.tealSoft,
        onSelected: (_) => setState(() => filter = k),
      );
}

String _status(SeerahEvent e) => SeerahProgress.read.contains(e.id)
    ? 'مقروء'
    : SeerahProgress.isLast(e.id)
        ? 'تقرؤه الآن'
        : 'لم يُقرأ';

class _TimelineRow extends StatelessWidget {
  final Seerah s;
  final SeerahEvent e;
  final bool last;
  final VoidCallback onBack;
  const _TimelineRow(this.s, this.e, {required this.last, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final read = SeerahProgress.read.contains(e.id);
    final now = !read && SeerahProgress.isLast(e.id);
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          width: 26,
          child: Stack(alignment: Alignment.center, children: [
            Positioned(
                top: 0,
                bottom: last ? null : 0,
                height: last ? 30 : null,
                child: Container(width: 2, color: read ? SC.teal : AppColors.border)),
            Container(
              width: read || now ? 18 : 14,
              height: read || now ? 18 : 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: now ? SC.amber : read ? SC.teal : AppColors.surface,
                border: Border.all(color: read || now ? Colors.transparent : AppColors.border, width: 2),
              ),
              child: read ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
            ),
          ]),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _EventTile(s, e, onBack: onBack, highlight: now),
          ),
        ),
      ]),
    );
  }
}

class _EventTile extends StatelessWidget {
  final Seerah s;
  final SeerahEvent e;
  final VoidCallback onBack;
  final bool highlight;
  const _EventTile(this.s, this.e, {required this.onBack, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    final fg = highlight ? Colors.white : AppColors.text;
    final sub = highlight ? Colors.white70 : AppColors.subtle;
    return Material(
      color: highlight ? SC.teal : AppColors.surface,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: highlight ? BorderSide.none : BorderSide(color: AppColors.border)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await openEvent(context, s, e);
          onBack();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(
                child: Text(e.title,
                    style: TextStyle(fontSize: highlight ? 18 : 16, fontWeight: FontWeight.bold, color: fg)),
              ),
              KindChip(e.kind),
            ]),
            const SizedBox(height: 4),
            Text(
                [
                  if (e.when != null) e.when!,
                  '${arDigits(e.cards.length)} بطاقات',
                  _status(e),
                ].join(' • '),
                style: TextStyle(fontSize: 13, color: sub)),
          ]),
        ),
      ),
    );
  }
}

// ──────────────────────────────── Event ────────────────────────────────

class SeerahEventView extends StatefulWidget {
  final Seerah s;
  final SeerahEvent e;
  const SeerahEventView(this.s, this.e, {super.key});
  @override
  State<SeerahEventView> createState() => _SeerahEventViewState();
}

/// One event as a short illustrated story: swipe card to card like pages
/// of a book; details and sources open as sheets.
class _SeerahEventViewState extends State<SeerahEventView> {
  final pages = PageController();
  int card = 0;
  late final hasDetails = widget.e.facts.isNotEmpty || widget.e.lat != null || widget.e.people.isNotEmpty;
  late final scene = sceneOf(widget.e);

  @override
  void dispose() {
    pages.dispose();
    super.dispose();
  }

  void _go(int i) => pages.animateToPage(i,
      duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);

  void _sheet(Widget Function(ScrollController) body) => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => SeerahRtl(
          child: DraggableScrollableSheet(
              expand: false, initialChildSize: .7, maxChildSize: .95, builder: (_, sc) => body(sc)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = widget.s, e = widget.e;
    final n = e.cards.length, last = card == n - 1;
    final next = s.next(e);
    return SeerahRtl(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          title: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          actions: [
            if (hasDetails)
              // a bare (i) read as a warning sign; say what it opens
              TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  onPressed: () => _sheet(_details),
                  icon: const Icon(Icons.groups_rounded),
                  label: const Text('التفاصيل')),
            IconButton(
                tooltip: 'الآيات والمصادر',
                onPressed: () => _sheet(_refs),
                icon: const Icon(Icons.menu_book_rounded)),
          ],
        ),
        body: Column(children: [
          // where you are in the story, and the index: tap a dash or the
          // counter to jump
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
            child: Row(children: [
              for (var i = 0; i < n; i++)
                Expanded(
                  child: Semantics(
                    button: true,
                    label: e.cards[i].title,
                    child: InkWell(
                      onTap: () => _go(i),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 5,
                          margin: const EdgeInsetsDirectional.only(end: 4),
                          decoration: BoxDecoration(
                              color: i <= card ? SC.teal : SC.tealSoft,
                              borderRadius: BorderRadius.circular(3)),
                        ),
                      ),
                    ),
                  ),
                ),
              PopupMenuButton<int>(
                tooltip: 'فهرس القصة',
                onSelected: _go,
                itemBuilder: (_) => [
                  for (final (i, c) in e.cards.indexed)
                    PopupMenuItem(
                      value: i,
                      child: SeerahRtl(
                        child: Text('${arDigits(i + 1)}. ${c.title}',
                            style: TextStyle(fontWeight: i == card ? FontWeight.bold : FontWeight.normal)),
                      ),
                    ),
                ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('${arDigits(card + 1)} من ${arDigits(n)}',
                        style: TextStyle(fontWeight: FontWeight.bold, color: SC.tealDeep)),
                    Icon(Icons.expand_more_rounded, color: SC.tealDeep),
                  ]),
                ),
              ),
            ]),
          ),
          Expanded(
            child: PageView.builder(
              controller: pages,
              itemCount: n,
              onPageChanged: (i) {
                setState(() => card = i);
                // reaching the last card is reading the event
                if (i == n - 1) SeerahProgress.markRead(e.id);
              },
              itemBuilder: (_, i) => _page(i),
            ),
          ),
        ]),
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            decoration: BoxDecoration(
                color: AppColors.surface, border: Border(top: BorderSide(color: AppColors.border))),
            child: Row(children: [
              // in RTL arrow_back points right (back), arrow_forward left (on)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 50)),
                onPressed: card == 0 ? null : () => _go(card - 1),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('السابق'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: last ? SC.amber : SC.teal,
                      foregroundColor: last ? SC.onAmber : Colors.white,
                      textStyle: const TextStyle(fontFamily: 'Nabi', fontWeight: FontWeight.bold, fontSize: 15)),
                  iconAlignment: IconAlignment.end,
                  onPressed: () async {
                    if (!last) return _go(card + 1);
                    await SeerahProgress.markRead(e.id);
                    if (!context.mounted) return;
                    if (next == null) return Navigator.of(context).pop();
                    await SeerahProgress.open(s, next.id);
                    if (!context.mounted) return;
                    Navigator.of(context)
                        .pushReplacement(MaterialPageRoute(builder: (_) => SeerahEventView(s, next)));
                  },
                  icon: Icon(last && next == null ? Icons.check_rounded : Icons.arrow_forward_rounded),
                  label: Text(
                      !last
                          ? 'التالي'
                          : next == null
                              ? (s.isSeerah ? 'أتممت السيرة' : 'أتممت ${s.name}')
                              : 'الحدث التالي: ${next.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _page(int i) {
    final e = widget.e, c = e.cards[i];
    return ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 24), children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(
          // a quarter of an SE's screen at 170: shorter on short phones
          height: MediaQuery.sizeOf(context).height < 700 ? 130 : 170,
          child: CustomPaint(painter: ScenePainter(scene, i / math.max(1, e.cards.length - 1))),
        ),
      ),
      const SizedBox(height: 16),
      if (i == 0) ...[
        // top-aligned with a gap: a two-line date ran into the chip
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Text([if (e.when != null) e.when!, if (e.place != null) e.place!].join(' • '),
                style: TextStyle(fontSize: 14, color: AppColors.subtle)),
          ),
          const SizedBox(width: 8),
          KindChip(e.kind),
        ]),
        const SizedBox(height: 6),
      ],
      Text(c.title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.heading, height: 1.4)),
      const SizedBox(height: 10),
      Text(c.text, style: const TextStyle(fontSize: 18, height: 2)),
      const SizedBox(height: 16),
      Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
        GradeBadge(c.grade, c.by, word: widget.s.siraWord),
        TextButton.icon(
          style: TextButton.styleFrom(minimumSize: const Size(44, 40), foregroundColor: SC.teal),
          onPressed: () => showOriginal(context, widget.s, c.refs),
          icon: const Icon(Icons.format_quote_rounded, size: 18),
          label: const Text('النص الأصلي'),
        ),
      ]),
      if (i == e.cards.length - 1 && e.lat != null) ...[
        const SizedBox(height: 18),
        SCard(
          padding: EdgeInsets.zero,
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => SeerahMapView(widget.s, initial: e))),
          child: ListTile(
            leading: Icon(Icons.place_rounded, color: SC.teal),
            title: Text('أين حدث هذا؟ ${shortPlace(e)}'),
            trailing: const Icon(Icons.chevron_right_rounded),
          ),
        ),
      ],
    ]);
  }

  Widget _details(ScrollController sc) {
    final e = widget.e;
    return ListView(controller: sc, padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
      if (e.lat != null) ...[
        InkWell(
          onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => SeerahMapView(widget.s, initial: e))),
          child: MiniMap(e),
        ),
        const SizedBox(height: 14),
      ],
      for (final f in e.facts)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: SCard(
            onTap: () => showOriginal(context, widget.s, f.refs, title: f.label),
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(f.label, style: TextStyle(fontSize: 13, color: AppColors.subtle)),
              const SizedBox(height: 2),
              Text(f.value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, height: 1.6)),
              if (f.khilaf != null) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: SC.noteBg, borderRadius: BorderRadius.circular(10)),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.info_outline_rounded, size: 18, color: SC.noteText),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text('في المسألة خلاف: ${f.khilaf}',
                            style: TextStyle(fontSize: 13.5, height: 1.6, color: SC.noteText))),
                  ]),
                ),
              ],
              const SizedBox(height: 8),
              GradeBadge(f.grade, f.by, word: widget.s.siraWord),
            ]),
          ),
        ),
      if (e.people.isNotEmpty) ...[
        sectionTitle('الشخصيات في الحدث'),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('اضغط على أي اسم لتعرف من هو',
              style: TextStyle(fontSize: 13, color: AppColors.subtle)),
        ),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final p in e.people)
            ActionChip(
              avatar: Icon(Icons.person_outline_rounded, size: 18, color: SC.tealDeep),
              label: Text(p),
              backgroundColor: SC.tealSoft,
              side: BorderSide.none,
              onPressed: () => showPerson(context, widget.s, p, from: e),
            ),
        ]),
      ],
    ]);
  }

  Widget _refs(ScrollController sc) {
    final e = widget.e, s = widget.s;
    return ListView(controller: sc, padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
      if (e.verses.isNotEmpty) ...[
        sectionTitle('الآيات'),
        for (final v in e.verses) _VerseCard(v),
      ],
      if (e.hadith.isNotEmpty) ...[
        sectionTitle('الأحاديث'),
        for (final h in e.hadith)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('«${h.text}»', style: const TextStyle(fontSize: 16.5, height: 1.9)),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: Text(h.by, style: TextStyle(fontSize: 13, color: AppColors.subtle))),
                  if (h.grade.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(color: SC.tealSoft, borderRadius: BorderRadius.circular(10)),
                      child: Text(h.grade,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: SC.tealDeep)),
                    ),
                ]),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: SC.teal, padding: EdgeInsets.zero),
                  onPressed: () => showOriginal(context, s, h.refs),
                  child: const Text('موضعه في الكتاب'),
                ),
              ]),
            ),
          ),
      ],
      sectionTitle('المصادر'),
      SCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.booksOf(e.chapterKeys),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          for (final (i, k) in e.chapterKeys.indexed)
            InkWell(
              onTap: () => openUrl(s.chapters[k]!.url),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${arDigits(i + 1)}. ', style: TextStyle(color: SC.teal, fontWeight: FontWeight.bold)),
                  Expanded(child: Text(s.chapters[k]!.title, style: const TextStyle(height: 1.6))),
                  Icon(Icons.open_in_new_rounded, size: 16, color: SC.teal),
                ]),
              ),
            ),
        ]),
      ),
      const SizedBox(height: 12),
      Text(
          'ملخّص بلا إضافة. «ثابت»: آية، أو رواية عزاها المؤلف إلى الصحيح أو صحّح إسنادها. '
          '${s.siraNote}',
          style: TextStyle(fontSize: 13, height: 1.8, color: AppColors.subtle)),
    ]);
  }
}

class _VerseCard extends StatelessWidget {
  final VerseRef v;
  const _VerseCard(this.v);
  @override
  Widget build(BuildContext context) => FutureBuilder<List<Verse>>(
        future: DBHelper.getVerseRange((sura: v.sura, aya: v.from), (sura: v.sura, aya: v.to)),
        builder: (context, snap) {
          final vs = snap.data ?? const <Verse>[];
          final name = vs.isEmpty ? '' : vs.first.suraName ?? '';
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: SC.sand,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: SC.sandLine)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(
                  vs.map((x) => '${x.text} ﴿${arDigits(x.ayaNumber ?? '')}﴾').join(' '),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontFamily: 'Hafs', fontSize: 22, height: 2, color: AppColors.text),
                ),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(
                    child: Text(
                        'سورة $name • ${v.from == v.to ? 'الآية ${arDigits(v.from)}' : 'الآيات ${arDigits(v.from)}–${arDigits(v.to)}'}',
                        style: TextStyle(fontSize: 13, color: SC.sandText)),
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: SC.teal),
                    onPressed: vs.isEmpty
                        ? null
                        : () => Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => VerseListView(
                                suraNumber: v.sura, ayaNumber: v.from, SuraName: name))),
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: const Text('افتح في المصحف'),
                  ),
                ]),
                if (v.note != null)
                  Text(v.note!, style: TextStyle(fontSize: 13, color: SC.sandText, height: 1.6)),
              ]),
            ),
          );
        },
      );
}



/// Who [name] is: the short bio from the book, its source, and the other
/// events they appear in.
Future<void> showPerson(BuildContext context, Seerah s, String name, {SeerahEvent? from}) {
  final p = s.person(name);
  final also = p == null ? const <SeerahEvent>[] : [for (final e in s.eventsWith(p)) if (e != from) e];
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) => SeerahRtl(
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.55,
        maxChildSize: 0.9,
        builder: (_, sc) => ListView(
          controller: sc,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          children: [
            Text(p?.name ?? name, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            if (p != null) ...[
              const SizedBox(height: 4),
              Text(p.role, style: TextStyle(fontSize: 15, color: SC.tealDeep, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(p.text, style: const TextStyle(fontSize: 16.5, height: 1.9)),
              const SizedBox(height: 10),
              Row(children: [
                GradeBadge(p.grade, '', word: s.siraWord),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => showOriginal(context, s, p.refs),
                  icon: const Icon(Icons.menu_book_rounded, size: 18),
                  label: const Text('النص الأصلي'),
                ),
              ]),
            ] else
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text('لا توجد نبذة عنه بعد.', style: TextStyle(color: AppColors.subtle)),
              ),
            if (also.isNotEmpty) ...[
              const SizedBox(height: 8),
              sectionTitle('يظهر أيضًا في'),
              for (final e in also)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.history_edu_rounded, color: SC.teal),
                  title: Text(e.title),
                  trailing: const Icon(Icons.chevron_left_rounded),
                  onTap: () {
                    Navigator.pop(sheet);
                    openEvent(context, s, e);
                  },
                ),
            ],
          ],
        ),
      ),
    ),
  );
}
