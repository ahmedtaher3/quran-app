import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/adhan_prefs.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/l10n/l10n.dart';

const _icons = {
  Prayer.fajr: Icons.wb_twilight_rounded,
  Prayer.sunrise: Icons.wb_sunny_outlined,
  Prayer.dhuhr: Icons.light_mode_rounded,
  Prayer.asr: Icons.sunny,
  Prayer.maghrib: Icons.nights_stay_rounded,
  Prayer.isha: Icons.bedtime_rounded,
};

/// The six times of the day: done prayers fade, the next one is
/// highlighted, sunrise is shown for reference only. Rebuilt by
/// PrayerClock at each boundary, not every second.
class PrayerTimesList extends StatelessWidget {
  final PrayerSettings settings;
  final DateTime now;

  /// Per-prayer alert state for the bell; no bells when [onAlertTap] is null.
  final Map<Prayer, PrayerAlert> alerts;
  final void Function(Prayer)? onAlertTap;
  const PrayerTimesList({
    super.key,
    required this.settings,
    required this.now,
    this.alerts = const {},
    this.onAlertTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = settings.dayTimes(now);
    final (next, at) = nextPrayer(settings, now);
    // after isha: tomorrow's fajr (on the place's calendar)
    final tomorrow = settings.wall(at).day != settings.wall(now).day;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          for (final p in const [
            Prayer.fajr,
            Prayer.sunrise,
            Prayer.dhuhr,
            Prayer.asr,
            Prayer.maghrib,
            Prayer.isha,
          ])
            _Row(
              prayer: p,
              time: settings
                  .wall(p == next && tomorrow ? at : t.timeForPrayer(p)!),
              isNext: p == next,
              tomorrow: tomorrow,
              past: p != next && !t.timeForPrayer(p)!.isAfter(now),
              alert: settings.notify
                  ? (alerts[p] ?? const PrayerAlert()).mode
                  : AlertMode.off,
              onAlertTap: p == Prayer.sunrise || onAlertTap == null
                  ? null
                  : () => onAlertTap!(p),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final Prayer prayer;
  final DateTime time;
  final bool isNext, past, tomorrow;
  final AlertMode alert;
  final VoidCallback? onAlertTap;
  const _Row({
    required this.prayer,
    required this.time,
    required this.isNext,
    required this.past,
    required this.tomorrow,
    required this.alert,
    this.onAlertTap,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final sunrise = prayer == Prayer.sunrise;
    final fade = past ? 0.5 : 1.0;
    final l = context.l10n;
    // one unit for screen readers: "Fajr, 5:05 AM, Next, Fajr alert: Adhan";
    // a double tap opens the alert settings
    return MergeSemantics(
      child: AnimatedContainer(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 1),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: isNext ? AppColors.tealSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Opacity(
          opacity: fade,
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isNext ? primary : AppColors.tealSoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(_icons[prayer],
                    size: 19,
                    color: isNext
                        ? Theme.of(context).colorScheme.onPrimary
                        : primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  label: [
                    prayerNames[prayer]!,
                    prayerTime(context, time),
                    if (isNext) tomorrow ? l.prayerTomorrow : l.prayerUpcoming,
                    if (sunrise) l.prayerSunriseNote,
                  ].join(', '),
                  excludeSemantics: true,
                  // the sunrise note on its own line: inline it ran into the time
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(prayerNames[prayer]!,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: isNext
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  color: AppColors.text)),
                          if (isNext)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 1),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFB300),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                  tomorrow
                                      ? context.l10n.prayerTomorrow
                                      : context.l10n.prayerUpcoming,
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF3A2A00),
                                      fontWeight: FontWeight.w600)),
                            ),
                        ],
                      ),
                      if (sunrise)
                        Text(context.l10n.prayerSunriseNote,
                            style: TextStyle(
                                fontSize: 11.5, color: AppColors.subtle)),
                    ],
                  ),
                ),
              ),
              ExcludeSemantics(
                child: Text(prayerTime(context, time),
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: isNext ? FontWeight.bold : FontWeight.w500,
                        color: AppColors.text,
                        fontFeatures: const [FontFeature.tabularFigures()])),
              ),
              if (onAlertTap != null)
                IconButton(
                  tooltip: context.l10n
                      .prayerAlertTooltip(prayerNames[prayer]!, alert.label),
                  visualDensity: VisualDensity.compact,
                  onPressed: onAlertTap,
                  icon: Icon(
                    switch (alert) {
                      AlertMode.adhan => Icons.notifications_active_rounded,
                      AlertMode.notify => Icons.notifications_none_rounded,
                      AlertMode.off => Icons.notifications_off_outlined,
                    },
                    size: 20,
                    color: alert == AlertMode.off ? AppColors.subtle : primary,
                  ),
                )
              else if (prayer == Prayer.sunrise)
                const SizedBox(width: 40), // keeps times aligned with the bells
            ],
          ),
        ),
      ),
    );
  }
}
