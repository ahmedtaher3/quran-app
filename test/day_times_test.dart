import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:untitled/features/prayer/prayer_service.dart';

void main() {
  setUpAll(tzdata.initializeTimeZones);

  test("a far city's today is its own date, not the phone's", () {
    const tokyo = PrayerSettings(
        35.68, 139.69, CalculationMethod.muslim_world_league, Madhab.shafi, true,
        zone: 'Asia/Tokyo');
    final now = DateTime.utc(2026, 12, 18, 20); // 05:00 on the 19th in Tokyo
    expect(tokyo.dayTimes(now).fajr, tokyo.timesFor(DateTime(2026, 12, 19)).fajr);
    expect(tokyo.dayTimes(now, -1).fajr,
        tokyo.timesFor(DateTime(2026, 12, 18)).fajr);
  });
}
