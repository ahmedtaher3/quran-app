import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/l10n/l10n.dart';

String _two(int n) => n.toString().padLeft(2, '0');

String formatCountdown(Duration d) {
  final s = d.isNegative ? Duration.zero : d;
  return '${_two(s.inHours)}:${_two(s.inMinutes % 60)}:${_two(s.inSeconds % 60)}';
}

/// Next prayer, live countdown and a ring for the time gone since the
/// previous prayer. Only this card rebuilds every second (rebuilding the
/// whole page each second used to swallow taps on the tab bar).
class PrayerHeroCard extends StatefulWidget {
  final PrayerSettings settings;
  final VoidCallback? onAlertTap;

  /// Injectable for tests; the card reads it on every tick.
  final DateTime Function() clock;
  const PrayerHeroCard(
      {super.key, required this.settings, this.onAlertTap, this.clock = DateTime.now});

  @override
  State<PrayerHeroCard> createState() => _PrayerHeroCardState();
}

class _PrayerHeroCardState extends State<PrayerHeroCard> {
  // Started in initState: a lazy `late final _t = Timer.periodic(...)` is
  // only created on first read, which was dispose(), so it never ticked.
  late final Timer _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    final now = widget.clock();
    final (next, at) = nextPrayer(s, now);
    final (prev, from) = previousPrayer(s, now);
    final progress = prayerProgress(s, now);
    final left = at.difference(now);
    final tomorrow = at.day != now.day;
    final time = prayerTime(context, s.wall(at));
    final dark = AppSettings.instance.isDark;
    final noMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: context.l10n.prayerHeroSemantics(
          prayerNames[next]!, time, left.inHours, left.inMinutes % 60),
      // the ticking digits would flood TalkBack: only the label and the
      // alert chip (a button of its own) are exposed
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: dark
                ? const [Color(0xFF0A332D), Color(0xFF00564C), Color(0xFF00695C)]
                : const [Color(0xFF004D40), Color(0xFF00796B), Color(0xFF00897B)],
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            const Positioned.fill(
                child: CustomPaint(painter: _StarPatternPainter())),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ExcludeSemantics(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                            Text(context.l10n.widgetNext,
                                style: const TextStyle(color: Colors.white70, fontSize: 13)),
                            Text(prayerNames[next]!,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    height: 1.3,
                                    fontWeight: FontWeight.bold)),
                            Text(tomorrow ? '$time • ${context.l10n.prayerTomorrow}' : time,
                                style: const TextStyle(color: Colors.white, fontSize: 15)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            _AlertChip(on: s.notify, onTap: widget.onAlertTap),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ExcludeSemantics(
                        child: TweenAnimationBuilder<double>(
                        tween: Tween(end: progress),
                        duration: noMotion
                            ? Duration.zero
                            : const Duration(milliseconds: 800),
                        builder: (context, p, _) => _Ring(
                          progress: p,
                          countdown: formatCountdown(left),
                        ),
                      ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ExcludeSemantics(
                    child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.l10n.prayerSince(
                              prayerNames[prev]!, prayerTime(context, s.wall(from))),
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(context.l10n.prayerElapsed((progress * 100).round()),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ),
                    ],
                  ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AlertChip extends StatelessWidget {
  final bool on;
  final VoidCallback? onTap;
  const _AlertChip({required this.on, this.onTap});

  @override
  Widget build(BuildContext context) {
    // its own node: otherwise it merges into the card's label
    return Semantics(
      container: true,
      button: true,
      child: Material(
      color: Colors.white.withValues(alpha: 0.16),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(on ? Icons.notifications_active_rounded : Icons.notifications_off_outlined,
                  size: 14, color: Colors.white),
              const SizedBox(width: 4),
              Flexible(
                child: Text(on ? context.l10n.prayerAdhanOn : context.l10n.prayerAdhanOff,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class _Ring extends StatelessWidget {
  final double progress;
  final String countdown;
  const _Ring({required this.progress, required this.countdown});

  @override
  Widget build(BuildContext context) {
    // smaller on short phones (SE: 667pt) so more of the day's list shows
    final d = MediaQuery.sizeOf(context).height < 700 ? 96.0 : 116.0;
    return SizedBox(
      width: d,
      height: d,
      child: CustomPaint(
        painter: _RingPainter(progress),
        // large text shrinks the countdown to the ring instead of overflowing
        child: Padding(
          padding: EdgeInsets.all(d * 0.12),
          child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(countdown,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto',
                        fontFeatures: [FontFeature.tabularFigures()])),
              ),
              Text(context.l10n.prayerRemaining,
                  style: const TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 6;
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..color = Colors.white.withValues(alpha: 0.16);
    canvas.drawCircle(c, r, track);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFFFC233);
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -math.pi / 2,
        2 * math.pi * progress.clamp(0.0, 1.0), false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

/// Faint eight-point star grid, the app's Islamic geometric accent.
class _StarPatternPainter extends CustomPainter {
  const _StarPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Colors.white.withValues(alpha: 0.08);
    const step = 34.0, half = 9.0;
    for (var y = 0.0; y < size.height + step; y += step) {
      for (var x = 0.0; x < size.width + step; x += step) {
        final c = Offset(x, y);
        canvas.drawRect(Rect.fromCenter(center: c, width: half * 2, height: half * 2), p);
        canvas.save();
        canvas.translate(c.dx, c.dy);
        canvas.rotate(math.pi / 4);
        canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: half * 2, height: half * 2), p);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_StarPatternPainter old) => false;
}
