import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';
import 'package:untitled/features/prayer/prayer_service.dart';

void main() {
  test('after-prayer nudges: 10 min after each prayer, future only, fits ids', () {
    const cairo = PrayerSettings(
        30.04, 31.24, CalculationMethod.egyptian, Madhab.shafi, true);
    final now = DateTime(2026, 12, 18, 13);
    final t = AfterPrayerReminder.plan(cairo, now);
    expect(t.every((x) => x.isAfter(now)), isTrue);
    expect(t.length, lessThanOrEqualTo(
        AfterPrayerReminder.lastId - AfterPrayerReminder.baseId + 1));
    // the first nudge follows the first prayer whose nudge is still ahead
    final day = cairo.timesFor(now);
    final first = fivePrayers
        .map((p) => day.timeForPrayer(p)!.add(AfterPrayerReminder.delay))
        .firstWhere((x) => x.isAfter(now));
    expect(t.first, first);
  });
}
