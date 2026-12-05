import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:untitled/features/prayer/cities.dart';
import 'package:untitled/features/prayer/prayer_service.dart';

void main() {
  tzdata.initializeTimeZones();
  const cairo = PrayerSettings(30.0444, 31.2357, CalculationMethod.egyptian, Madhab.shafi, false);

  test('changing the method changes isha (Cairo)', () {
    final day = DateTime(2026, 12, 5);
    final uq = cairo.copyWith(method: CalculationMethod.umm_al_qura);
    expect(uq.timesFor(day).isha, isNot(cairo.timesFor(day).isha));
    expect(uq.timesFor(day).maghrib, cairo.timesFor(day).maghrib);
  });

  test('a manual city shows its own wall clock and keeps its zone', () {
    const riyadh = PrayerSettings(24.7136, 46.6753, CalculationMethod.umm_al_qura,
        Madhab.shafi, false, zone: 'Asia/Riyadh');
    expect(riyadh.auto, isFalse);
    expect(cairo.auto, isTrue);
    expect(riyadh.copyWith(notify: true).zone, 'Asia/Riyadh');
    final t = DateTime.utc(2026, 12, 5, 15, 0); // 18:00 in Riyadh (UTC+3)
    expect(riyadh.wall(t).hour, 18);
  });

  test('city json round trip and same-place check', () {
    const c = City('الرياض', 24.7136, 46.6753, 'Asia/Riyadh');
    final back = City.fromJson(c.toJson());
    expect(back.name, c.name);
    expect(back.zone, 'Asia/Riyadh');
    expect(back.samePlace(const City('x', 24.714, 46.675)), isTrue);
    expect(back.samePlace(cities.first), isFalse);
    expect(cities.every((c) => c.zone != null), isTrue);
  });
}
