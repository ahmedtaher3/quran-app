import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/hifz/hifz_store.dart';
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/features/stats/stats.dart';
import 'package:untitled/l10n/l10n.dart';

const _teal = Color(0xFF00695C);
const _arDays = ['ن', 'ث', 'ر', 'خ', 'ج', 'س', 'ح']; // Mon..Sun

class StatsData {
  final int streak, longest, today, verses, pages, suras, khatmas;
  final List<({DateTime day, int verses})> week;
  final int hifzCards, hifzSettled, listenSeconds;
  StatsData(this.streak, this.longest, this.today, this.verses, this.pages,
      this.suras, this.khatmas, this.week,
      {this.hifzCards = 0, this.hifzSettled = 0, this.listenSeconds = 0});

  /// An ayah counts as settled once its review gap reaches three weeks.
  static const settledDays = 21;

  static Future<StatsData> load() async {
    final perDay = await DBHelper.versesPerDay();
    final totals = await DBHelper.readTotals();
    final now = DateTime.now();
    final days = perDay.keys.toSet();
    final cards = await HifzStore.all();
    return StatsData(
      currentStreak(days, now),
      longestStreak(days),
      perDay[DBHelper.dayKey(now)] ?? 0,
      totals.verses,
      totals.pages,
      totals.suras,
      await KhatmaStore.completedCount(),
      lastDays(perDay, now, 7),
      hifzCards: cards.length,
      hifzSettled: cards.where((c) => c.interval >= settledDays).length,
      listenSeconds: await ListenTime.seconds(),
    );
  }
}

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(context.l10n.statsTitle,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: _teal,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<StatsData>(
        future: StatsData.load(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final s = snap.data!;
          final list = achievements(
            totalVerses: s.verses,
            suras: s.suras,
            longest: s.longest,
            khatmas: s.khatmas,
          );
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _streakCard(context, s),
              const SizedBox(height: 16),
              Row(
                children: [
                  _tile(context.l10n.statsTodayVerses, "${s.today}", Icons.today_rounded),
                  const SizedBox(width: 12),
                  _tile(context.l10n.statsLongest, context.l10n.statsDays(s.longest),
                      Icons.trending_up_rounded),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _tile(context.l10n.statsVersesRead, "${s.verses}",
                      Icons.format_list_numbered_rtl_rounded),
                  const SizedBox(width: 12),
                  _tile(context.l10n.statsOfMushaf,
                      "\u2066${(s.pages / totalPages * 100).toStringAsFixed(1)}%\u2069",
                      Icons.pie_chart_rounded),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _tile(
                      context.l10n.statsListening,
                      context.l10n.statsHoursMinutes(
                          '${s.listenSeconds ~/ 3600}',
                          '${s.listenSeconds % 3600 ~/ 60}'),
                      Icons.headphones_rounded),
                  const SizedBox(width: 12),
                  _tile(context.l10n.statsHifzSettled,
                      // Nabi's slash reads as a comma ("0 ,0"): say it in words
                      context.l10n.azkarProgress('${s.hifzSettled}', '${s.hifzCards}'),
                      Icons.psychology_rounded),
                ],
              ),
              const SizedBox(height: 12),
              _WeekGoalCard(s.week.fold(0, (a, d) => a + d.verses)),
              const SizedBox(height: 20),
              _section(context.l10n.statsLast7Days),
              _weekChart(context, s.week),
              const SizedBox(height: 20),
              _section(context.l10n.statsAchievements),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
                children: [for (final a in list) _achievement(a)],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _streakCard(BuildContext context, StatsData s) {
    final active = s.today > 0;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: active
              ? const [Color(0xFFFF8F00), Color(0xFFFFB300)]
              : const [Color(0xFF004D40), Color(0xFF00897B)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_fire_department_rounded,
              color: Colors.white, size: 64),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.statsDays(s.streak),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold)),
                Text(
                  s.streak == 0
                      ? context.l10n.statsStreakStart
                      : active
                          ? context.l10n.statsStreakActive
                          : context.l10n.statsStreakKeep,
                  style: const TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 10,
                offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: _teal),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(color: AppColors.subtle)),
          ],
        ),
      ),
    );
  }

  Widget _section(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(t,
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.heading)),
      );

  Widget _weekChart(BuildContext context, List<({DateTime day, int verses})> week) {
    final maxV = week.fold<int>(1, (m, d) => d.verses > m ? d.verses : m);
    return Container(
      height: 170,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final d in week)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(d.verses == 0 ? "" : "${d.verses}",
                      style: TextStyle(
                          fontSize: 11, color: AppColors.subtle)),
                  const SizedBox(height: 4),
                  Container(
                    width: 18,
                    height: 4 + 80 * d.verses / maxV,
                    decoration: BoxDecoration(
                      color: d.verses == 0
                          ? AppColors.tealSoft
                          : Colors.teal.shade400,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                      AppSettings.instance.isArabic
                          ? _arDays[d.day.weekday - 1]
                          : MaterialLocalizations.of(context)
                              .narrowWeekdays[d.day.weekday % 7],
                      style: TextStyle(color: AppColors.subtle)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _achievement(Achievement a) {
    final c = a.earned ? const Color(0xFFFFA000) : AppColors.subtle;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: a.earned ? AppColors.amberSoft : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: a.earned ? Colors.amber.shade200 : AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(a.icon, color: c, size: 34),
          const SizedBox(height: 6),
          Text(a.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: a.earned ? AppColors.text : AppColors.subtle)),
          const SizedBox(height: 2),
          Text(a.hint,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.subtle)),
        ],
      ),
    );
  }
}

/// Verses in the last 7 days against the reader's goal; tap to change it.
class _WeekGoalCard extends StatefulWidget {
  final int done;
  const _WeekGoalCard(this.done);
  @override
  State<_WeekGoalCard> createState() => _WeekGoalCardState();
}

class _WeekGoalCardState extends State<_WeekGoalCard> {
  int? _goal;

  @override
  void initState() {
    super.initState();
    WeekGoal.load().then((g) => mounted ? setState(() => _goal = g) : null);
  }

  Future<void> _pick() async {
    final l = context.l10n;
    final v = await showDialog<int>(
      context: context,
      builder: (c) => SimpleDialog(
        title: Text(l.statsWeekGoal),
        children: [
          for (final o in [...WeekGoal.options, 0])
            RadioListTile<int>(
              value: o,
              groupValue: _goal,
              title: Text(o == 0 ? l.statsGoalOff : '$o'),
              onChanged: (v) => Navigator.pop(c, v),
            ),
        ],
      ),
    );
    if (v == null) return;
    await WeekGoal.save(v);
    if (mounted) setState(() => _goal = v);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final goal = _goal ?? 0;
    final reached = goal > 0 && widget.done >= goal;
    return Card(
      elevation: 0,
      color: AppColors.surface,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: reached ? AppColors.success : AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: _pick,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(reached ? Icons.emoji_events_rounded : Icons.flag_rounded,
                    color: reached ? AppColors.success : _teal),
                const SizedBox(width: 8),
                Text(l.statsWeekGoal,
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.text)),
              ]),
              const SizedBox(height: 10),
              if (goal == 0)
                Text(l.statsWeekGoalSet,
                    style: TextStyle(color: AppColors.subtle))
              else ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (widget.done / goal).clamp(0, 1).toDouble(),
                    minHeight: 10,
                    color: reached ? AppColors.success : _teal,
                    backgroundColor: AppColors.border,
                  ),
                ),
                const SizedBox(height: 8),
                Text(l.statsWeekGoalProgress('${widget.done}', '$goal'),
                    style: TextStyle(color: AppColors.subtle)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
