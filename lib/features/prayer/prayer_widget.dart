import 'package:adhan/adhan.dart';
import 'package:home_widget/home_widget.dart';
import 'package:untitled/features/prayer/prayer_service.dart';

/// Feeds the native home-screen prayer widget (Android + iOS).
///
/// The widget gets a flat list of epoch seconds: 5 prayers per day for the
/// next [_days] days. Native code picks the first one after "now", so it keeps
/// highlighting and counting down correctly without the app running.
class PrayerWidget {
  static const _days = 30; // ponytail: widget goes stale if the app isn't opened for a month
  static const _key = 'prayer_times';
  static const _android = 'com.tarik.al.quran.PrayerWidgetProvider';

  static Future<void> init() async {
    await HomeWidget.setAppGroupId('group.com.ahmedtaher.quran');
    final s = await PrayerStore.load();
    if (s == null) return;
    await push(s); // roll the 30-day window forward
    await PrayerStore.scheduleAdhan(s); // and the 5-day notification window
  }

  static Future<void> push(PrayerSettings s) async {
    final now = DateTime.now();
    final out = <int>[];
    for (var d = 0; d < _days; d++) {
      final t = s.timesFor(DateTime(now.year, now.month, now.day + d));
      for (final p in [Prayer.fajr, Prayer.dhuhr, Prayer.asr, Prayer.maghrib, Prayer.isha]) {
        out.add(t.timeForPrayer(p)!.millisecondsSinceEpoch ~/ 1000);
      }
    }
    await HomeWidget.saveWidgetData<String>(_key, out.join(','));
    await HomeWidget.updateWidget(
        qualifiedAndroidName: _android, iOSName: 'PrayerWidget');
    // Android: redraw at each prayer so the highlight moves (iOS uses its timeline)
    await HomeWidget.scheduleWidgetUpdates(
        [for (final t in out) DateTime.fromMillisecondsSinceEpoch(t * 1000)],
        qualifiedAndroidName: _android);
  }
}
