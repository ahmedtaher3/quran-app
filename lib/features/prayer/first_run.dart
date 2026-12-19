import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/app_nav.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/prayer/cities.dart';
import 'package:untitled/features/prayer/prayer_background.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

/// Once per install, right after the home screen shows: explains why the
/// app wants the location, then asks the system; on Android 12+ explains
/// "Alarms & reminders" (adhan on the minute) and opens that page. A found
/// place is saved with its country's calculation method and the adhan on.
class PrayerFirstRun {
  static const _k = 'prayer_first_run_done';

  /// True when it ran on this launch.
  static Future<bool> run() async {
    final sp = await SharedPreferences.getInstance();
    if (sp.getBool(_k) ?? false) return false;
    await sp.setBool(_k, true);

    if (await PrayerStore.load() == null &&
        await _ask(Icons.location_on_rounded, l10n.firstRunLocationTitle,
            l10n.firstRunLocationBody)) {
      try {
        final (pos, _) = await PrayerStore.locate(quick: true);
        if (pos != null) {
          // times on the home screen now, with the phone region's method;
          // geocoding (network, up to 8 s) corrects it right after
          final (method, madhab) = methodForRegion();
          final s = PrayerSettings(
              pos.latitude, pos.longitude, method, madhab, true);
          PrayerStore.current.value = s;
          await PlaceStore.save(nearestCity(pos.latitude, pos.longitude)?.name);
          await PrayerStore.save(s);
          PrayerBackground.ensurePeriodic();
          final (m2, h2) = await methodAt(pos.latitude, pos.longitude);
          if (m2 != method || h2 != madhab) {
            await PrayerStore.save(s.copyWith(method: m2, madhab: h2));
          }
        }
      } catch (e) {
        debugPrint('first run location: $e'); // the prayer screen can retry
      }
    }
    await Notifications.requestPermission(); // no-op if already answered
    AzkarReminders.refillSalawat(); // planned again now that alerts may show
    if (Platform.isAndroid &&
        !await Notifications.canScheduleExact() &&
        await _ask(Icons.alarm_rounded, l10n.firstRunExactTitle,
            l10n.firstRunExactBody)) {
      await Notifications.requestExactAlarms();
    }
    return true;
  }

  /// Our own explainer before a system prompt: true = Allow, false = Skip.
  static Future<bool> _ask(IconData icon, String title, String body) async {
    final ctx = appNavigatorKey.currentContext;
    if (ctx == null) return false;
    final ok = await showDialog<bool>(
      context: ctx,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        icon: Icon(icon, size: 40, color: AppColors.heading),
        title: Text(title, textAlign: TextAlign.center),
        content: Text(body, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l10n.firstRunSkip)),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l10n.firstRunAllow)),
        ],
      ),
    );
    return ok ?? false;
  }
}
