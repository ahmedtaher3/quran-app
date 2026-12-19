import 'dart:async';

import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/prayer_view.dart';
import 'package:untitled/features/prayer/widgets/time_format.dart';
import 'package:untitled/l10n/l10n.dart';

const _five = [
  Prayer.fajr,
  Prayer.dhuhr,
  Prayer.asr,
  Prayer.maghrib,
  Prayer.isha
];

/// Home-screen strip: the five prayers, the next one highlighted with a
/// minutes countdown, and a refresh button that re-reads the location.
class PrayerRow extends StatefulWidget {
  const PrayerRow({super.key});

  @override
  State<PrayerRow> createState() => _PrayerRowState();
}

class _PrayerRowState extends State<PrayerRow> {
  late final Timer _t;
  bool _busy = false;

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

  Future<void> _refresh() async {
    setState(() => _busy = true);
    final (_, err) = await PrayerStore.refreshLocation();
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  static String _left(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}";
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: PrayerStore.current,
      builder: (context, s, _) {
        final now = DateTime.now();
        final (next, at) = s == null ? (null, now) : nextPrayer(s, now);
        // after isha the next prayer is tomorrow's fajr: show tomorrow's times
        final times = s?.dayTimes(at);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const PrayerView())),
              child: Container(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.tealSoft),
                ),
                // no location yet: a clear call to set it, not a cut-off line
                child: s == null
                    ? const _NoLocation()
                    : LayoutBuilder(builder: (context, box) {
                        // the worded qibla button needs ~300pt at normal text;
                        // a narrow phone with larger text gets the icon instead,
                        // or it squeezes the prayer's name to "العـ..."
                        final compactQibla =
                            MediaQuery.textScalerOf(context).scale(300) >
                                box.maxWidth;
                        return Column(
                          children: [
                            Row(
                              children: [
                                // Expanded, not Flexible + Spacer: a loose Flexible
                                // leaves its unused half after the button, which
                                // floated it to the middle of the card.
                                Expanded(
                                  // spoken once, in words: the ticking digits
                                  // would be re-read every second
                                  child: Semantics(
                                    label: next == null
                                        ? null
                                        : context.l10n.prayerHeroSemantics(
                                            prayerNames[next]!,
                                            TimeOfDay.fromDateTime(s.wall(at))
                                                .format(context),
                                            at.difference(now).inHours,
                                            at.difference(now).inMinutes % 60),
                                    excludeSemantics: next != null,
                                    child: Row(
                                      children: [
                                        Icon(Icons.mosque_rounded,
                                            size: 18,
                                            color: Colors.teal.shade600),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            next == null
                                                ? context
                                                    .l10n.prayerRowNoLocation
                                                : prayerNames[next]!,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.heading),
                                          ),
                                        ),
                                        if (next != null) ...[
                                          const SizedBox(width: 10),
                                          // shrinks rather than overflow at large text
                                          Flexible(
                                            child: FittedBox(
                                              fit: BoxFit.scaleDown,
                                              child: Directionality(
                                                textDirection:
                                                    TextDirection.ltr,
                                                child: Text(
                                                    _left(at.difference(now)),
                                                    style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors
                                                            .teal.shade600,
                                                        fontFeatures: const [
                                                          FontFeature
                                                              .tabularFigures()
                                                        ])),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                                // the qibla's way in from home: no tile of its own;
                                // it needs a location, like the times
                                Padding(
                                  padding:
                                      const EdgeInsetsDirectional.only(end: 6),
                                  child: _QiblaButton(compact: compactQibla),
                                ),
                                // re-reading the GPS only makes sense in automatic mode
                                if (s.auto)
                                  SizedBox.square(
                                    dimension: 40,
                                    child: IconButton(
                                      tooltip: context.l10n.prayerRowRefresh,
                                      padding: EdgeInsets.zero,
                                      style: IconButton.styleFrom(
                                          backgroundColor: AppColors.tealSoft),
                                      onPressed: _busy ? null : _refresh,
                                      icon: _busy
                                          ? const SizedBox(
                                              width: 18,
                                              height: 18,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2))
                                          : Icon(Icons.refresh_rounded,
                                              size: 20,
                                              color: Colors.teal.shade600),
                                    ),
                                  )
                                else
                                  const SizedBox(height: 40),
                              ],
                            ),
                            if (times != null) const SizedBox(height: 8),
                            if (times != null)
                              Row(
                                children: [
                                  for (final p in _five)
                                    Expanded(
                                        child: _cell(
                                            context, s, p, times, p == next)),
                                ],
                              ),
                          ],
                        );
                      }),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _cell(BuildContext context, PrayerSettings s, Prayer p, PrayerTimes t,
      bool on) {
    final at = s.wall(t.timeForPrayer(p)!);
    // shown with an LTR isolate so RTL UIs keep "5:05 PM" in order; the
    // screen reader gets the plain form: "Fajr, 5:05 AM, Next"
    final time = prayerTime(context, at);
    return Semantics(
      label: [
        prayerNames[p]!,
        TimeOfDay.fromDateTime(at).format(context),
        if (on) context.l10n.prayerUpcoming
      ].join(', '),
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: on ? const Color(0xFF00695C) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            // one line, shrunk like the time: a wrapped "المغر/ب" pushed its
            // time below the others
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(prayerNames[p]!,
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: 12,
                      color: on ? Colors.white70 : AppColors.subtle)),
            ),
            const SizedBox(height: 2),
            FittedBox(
              child: Text(time,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: on ? Colors.white : AppColors.text)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the compass. When the word no longer fits beside the countdown
/// ([compact]), it shrinks to the icon (the name stays spoken).
class _QiblaButton extends StatelessWidget {
  const _QiblaButton({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    void open() => Navigator.push(context,
        MaterialPageRoute(builder: (_) => const PrayerView(qibla: true)));
    final label = context.l10n.homeQuickQibla;
    final fg = Colors.teal.shade700;
    if (compact) {
      return SizedBox.square(
        dimension: 40,
        child: IconButton(
          tooltip: label,
          padding: EdgeInsets.zero,
          style: IconButton.styleFrom(backgroundColor: AppColors.tealSoft),
          onPressed: open,
          icon: Icon(Icons.explore_rounded, size: 20, color: fg),
        ),
      );
    }
    return SizedBox(
      height: 36,
      child: TextButton.icon(
        onPressed: open,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.tealSoft,
          foregroundColor: fg,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: const StadiumBorder(),
        ),
        icon: const Icon(Icons.explore_rounded, size: 18),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

/// First launch: what the card needs and how to get it, in full words.
/// The whole card opens the prayer screen, which asks for the location.
class _NoLocation extends StatelessWidget {
  const _NoLocation();

  @override
  Widget build(BuildContext context) {
    final teal = Colors.teal.shade700;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.tealSoft, shape: BoxShape.circle),
            child: Icon(Icons.location_on_rounded, color: teal, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.prayerRowNoLocation,
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                        color: AppColors.heading)),
                const SizedBox(height: 4),
                Text(context.l10n.prayerRowNoLocationHint,
                    style: TextStyle(fontSize: 14, color: AppColors.subtle)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // points into the screen: left in RTL, right in LTR
          Icon(Icons.arrow_forward_ios_rounded,
              size: 18, color: AppColors.subtle),
        ],
      ),
    );
  }
}
