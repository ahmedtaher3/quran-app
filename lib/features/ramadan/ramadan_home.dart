import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/presentation/view/widgets/reader_controls.dart'
    show uiNum;
import 'package:untitled/features/hijri/hijri_calendar_view.dart'
    show gregorianText;
import 'package:untitled/features/khatma/khatma.dart';
import 'package:untitled/features/khatma/khatma_view.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/prayer_view.dart';
import 'package:untitled/features/prayer/widgets/prayer_hero_card.dart'
    show formatCountdown;
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/features/ramadan/imsakiya_view.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:untitled/l10n/l10n.dart';

const _gold = Color(0xFFFFC233);

/// Night-sky colors shared by the Ramadan card and the home header.
List<Color> ramadanSky() => AppSettings.instance.isDark
    ? const [Color(0xFF0B1220), Color(0xFF12263A), Color(0xFF0A332D)]
    : const [Color(0xFF14213D), Color(0xFF1B3A4B), Color(0xFF00695C)];

/// The top of the home screen in Ramadan mode: greeting and countdown
/// card, the iftar dua and a khatma nudge.
class RamadanHome extends StatelessWidget {
  const RamadanHome({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            _FastCard(),
            SizedBox(height: 12),
            _DuaCard(),
            SizedBox(height: 12),
            _RamadanKhatma(),
          ],
        ),
      );
}

class _FastCard extends StatefulWidget {
  const _FastCard();

  @override
  State<_FastCard> createState() => _FastCardState();
}

class _FastCardState extends State<_FastCard> {
  late final Timer _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
    if (PrayerStore.current.value == null) PrayerStore.load();
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  void _go(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    final h = hijriOn(now, Ramadan.adjust);
    final subtitle = h.hMonth == 9
        ? l.ramadanTodayDay(uiNum(h.hDay))
        : l.ramadanStartsOn(
            gregorianText(ramadanDates(now, adjust: Ramadan.adjust).first));
    final s = PrayerStore.current.value;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: ramadanSky(),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
              child: CustomPaint(
                  painter: _SkyPainter(
                      rtl: Directionality.of(context) == TextDirection.rtl))),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // keep clear of the moon and lantern painted at the end
                // side: a long title (English) ran under the lantern
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 124),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(l.ramadanKareem,
                        style: const TextStyle(
                            color: _gold,
                            fontSize: 26,
                            height: 1.3,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 84),
                  child: Text(subtitle,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 14)),
                ),
                const SizedBox(height: 16),
                if (s == null)
                  _noLocation(context)
                else
                  _countdown(context, s, now),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    onPressed: () => _go(const ImsakiyaView()),
                    icon: const Icon(Icons.table_rows_rounded, size: 18),
                    label: Text(l.ramadanImsakiya),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _countdown(BuildContext context, PrayerSettings s, DateTime now) {
    final l = context.l10n;
    final f = fastTarget(s, now, imsakMinutes: Ramadan.prefs.imsakMinutes);
    final label = f.toIftar ? l.ramadanUntilIftar : l.ramadanUntilImsak;
    final imsak = prayerTime(context, s.wall(f.imsak));
    final iftar = prayerTime(context, s.wall(f.iftar));
    return Semantics(
      container: true,
      label: '$label, ${f.toIftar ? iftar : imsak}. '
          '${l.ramadanImsak} $imsak, ${l.ramadanIftar} $iftar',
      excludeSemantics: true, // the ticking digits would flood TalkBack
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 13)),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text(formatCountdown(f.at.difference(now)),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                    fontFeatures: [FontFeature.tabularFigures()])),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: _TimeChip(Icons.nightlight_round, l.ramadanImsak,
                      imsak, !f.toIftar)),
              const SizedBox(width: 10),
              Expanded(
                  child: _TimeChip(Icons.wb_twilight_rounded, l.ramadanIftar,
                      iftar, f.toIftar)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _noLocation(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.ramadanNoLocation,
              style: const TextStyle(color: Colors.white, fontSize: 14)),
          const SizedBox(height: 8),
          FilledButton.tonal(
            onPressed: () => _go(const PrayerView()),
            child: Text(context.l10n.ramadanOpenPrayer),
          ),
        ],
      );
}

/// Imsak or iftar time; the one being counted down to is outlined in gold.
class _TimeChip extends StatelessWidget {
  final IconData icon;
  final String label, time;
  final bool on;
  const _TimeChip(this.icon, this.label, this.time, this.on);

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: on ? _gold : Colors.white.withValues(alpha: 0.15)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: on ? _gold : Colors.white70),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12)),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(time,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _DuaCard extends StatelessWidget {
  const _DuaCard();

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
        decoration: BoxDecoration(
          color: AppColors.amberSoft,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.volunteer_activism_rounded,
                    size: 18, color: AppColors.amberText),
                const SizedBox(width: 8),
                // wraps at large text sizes
                Expanded(
                  child: Text(context.l10n.ramadanIftarDuaTitle,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.amberText)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Arabic in every UI language, like the ayah of the day
            SizedBox(
              width: double.infinity,
              child: Text(iftarDua,
                  textDirection: TextDirection.rtl,
                  // a dua, not Quran: the Arabic UI font in every language
                  style: TextStyle(fontFamily: 'Nabi',
                      fontSize: 19, height: 1.8, color: AppColors.text)),
            ),
            Text(context.l10n.ramadanIftarDuaMeaning,
                style: TextStyle(fontSize: 12, color: AppColors.subtle)),
          ],
        ),
      );
}

/// "Finish the Quran in Ramadan": starts a khatma sized to the days left,
/// or shows today's portion of the running one.
class _RamadanKhatma extends StatefulWidget {
  const _RamadanKhatma();

  @override
  State<_RamadanKhatma> createState() => _RamadanKhatmaState();
}

class _RamadanKhatmaState extends State<_RamadanKhatma> {
  late Future<Khatma?> _k = KhatmaStore.load();

  void _reload() {
    if (mounted) setState(() => _k = KhatmaStore.load());
  }

  Future<void> _start(int days) async {
    await KhatmaStore.save(Khatma(days: days, start: DateTime.now()));
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return FutureBuilder<Khatma?>(
      future: _k,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const SizedBox(height: 72);
        }
        final k = snap.data;
        final days = ramadanKhatmaDays(DateTime.now(), adjust: Ramadan.adjust);
        final String title, subtitle;
        if (k == null || k.finished) {
          title = l.ramadanKhatmaTitle;
          subtitle = l.ramadanKhatmaPitch(
              uiNum(days), uiNum((totalPages / days).ceil()));
        } else {
          title = k.isOpen
              ? l.khatmaOpenTitle
              : k.doneToday(DateTime.now())
                  ? l.homeKhatmaDoneToday
                  : l.homeKhatmaToday;
          subtitle = k.isOpen
              ? '${l.khatmaFromPage(k.wirdStart)} • \u2066${k.percent}%\u2069'
              : l.homeKhatmaProgress(k.wirdStart, k.wirdEnd, k.percent);
        }
        return Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const KhatmaView()))
                .then((_) => _reload()),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: AppColors.amberSoft, shape: BoxShape.circle),
                    child: Icon(Icons.auto_stories_rounded,
                        color: AppColors.amberText),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text)),
                        const SizedBox(height: 2),
                        Text(subtitle,
                            style: TextStyle(
                                fontSize: 13, color: AppColors.subtle)),
                      ],
                    ),
                  ),
                  if (k == null || k.finished)
                    FilledButton(
                      onPressed: () => _start(days),
                      child: Text(l.ramadanKhatmaStart),
                    )
                  else
                    SizedBox(
                      width: 34,
                      height: 34,
                      child: CircularProgressIndicator(
                        value: k.progress,
                        strokeWidth: 4,
                        backgroundColor: AppColors.amberSoft,
                        valueColor: AlwaysStoppedAnimation(AppColors.amberText),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A crescent, a hanging lantern and a few stars, kept faint so the text
/// stays the focus. Drawn at the end side, away from the title.
class _SkyPainter extends CustomPainter {
  final bool rtl;
  const _SkyPainter({required this.rtl});

  @override
  void paint(Canvas canvas, Size size) {
    final star = Paint()..color = Colors.white.withValues(alpha: 0.35);
    final rnd = math.Random(7); // fixed seed: the same sky every frame
    for (var i = 0; i < 18; i++) {
      canvas.drawCircle(
          Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
          rnd.nextDouble() * 1.2 + 0.4,
          star);
    }

    // [d] from the end edge
    double end(double d) => rtl ? d : size.width - d;

    // crescent: a circle minus a shifted one
    final c = Offset(end(52), 40);
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: 22)),
      Path()
        ..addOval(
            Rect.fromCircle(center: c.translate(rtl ? -9 : 9, -6), radius: 19)),
    );
    canvas.drawPath(moon, Paint()..color = _gold.withValues(alpha: 0.85));

    // lantern on a string, beside the moon
    final x = end(104);
    final line = Paint()
      ..color = _gold.withValues(alpha: 0.5)
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset(x, 0), Offset(x, 20), line);
    final gold = Paint()..color = _gold.withValues(alpha: 0.7);
    canvas.drawPath(
        Path()
          ..moveTo(x - 8, 26)
          ..lineTo(x, 20)
          ..lineTo(x + 8, 26)
          ..close(),
        gold);
    final body = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, 38), width: 16, height: 22),
        const Radius.circular(5));
    canvas.drawCircle(Offset(x, 38), 16,
        Paint()..color = _gold.withValues(alpha: 0.12)); // glow
    canvas.drawRRect(body, Paint()..color = _gold.withValues(alpha: 0.35));
    canvas.drawRRect(
        body,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = _gold.withValues(alpha: 0.8));
    canvas.drawRect(
        Rect.fromCenter(center: Offset(x, 51), width: 10, height: 3), gold);
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.rtl != rtl;
}
