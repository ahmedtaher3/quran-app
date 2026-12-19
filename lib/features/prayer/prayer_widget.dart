import 'dart:io';

import 'package:adhan/adhan.dart';
import 'package:home_widget/home_widget.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

/// Feeds the iOS home-screen prayer widget (ios/PrayerWidget).
/// Android has its own widget, fed by [WidgetSync].
///
/// The widget gets a flat list of epoch seconds: 5 prayers per day for the
/// next [_days] days. Native code picks the first one after "now", so it keeps
/// highlighting and counting down correctly without the app running.
class PrayerWidget {
  // the app's background job doesn't run on iOS: carry half a year so the
  // widget only goes stale for someone who hasn't opened the app since
  static const _days = 180;
  static const _key = 'prayer_times';

  static Future<void> init() async {
    await HomeWidget.setAppGroupId('group.com.alhads.tarikalquran');
    final s = await PrayerStore.load();
    if (s == null) return;
    await push(s); // roll the window forward
  }

  static Future<void> push(PrayerSettings s) async {
    if (!Platform.isIOS) return;
    final now = DateTime.now();
    final out = <int>[];
    for (var d = 0; d < _days; d++) {
      final t = s.dayTimes(now, d);
      for (final p in [Prayer.fajr, Prayer.dhuhr, Prayer.asr, Prayer.maghrib, Prayer.isha]) {
        out.add(t.timeForPrayer(p)!.millisecondsSinceEpoch ~/ 1000);
      }
    }
    await HomeWidget.saveWidgetData<String>(_key, out.join(','));
    // native code can't read our ARBs, so hand it the labels it shows
    final t = l10n;
    for (final (k, v) in [
      ('widget_lang', AppSettings.instance.locale.languageCode),
      ('widget_names', t.widgetPrayerNames),
      ('widget_next', t.widgetNext),
      ('widget_in', t.widgetIn),
      ('widget_open', t.widgetOpenApp),
    ]) {
      await HomeWidget.saveWidgetData<String>(k, v);
    }
    await HomeWidget.updateWidget(iOSName: 'PrayerWidget');
  }
}
