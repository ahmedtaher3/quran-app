import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/ramadan/ramadan.dart';

void main() {
  // Cairo
  const s = PrayerSettings(
      30.0444, 31.2357, CalculationMethod.egyptian, Madhab.shafi, false);
  final today = DateTime(2026, 12, 5); // Jumada II 1448
  final ramadan = ramadanDates(today); // the coming Ramadan 1448
  final mid = ramadan[11]; // 12 Ramadan

  group('dates', () {
    test('the coming Ramadan, day 1 to the last, then Shawwal', () {
      expect(ramadan.length, inInclusiveRange(29, 30));
      final first = hijriOn(ramadan.first, 0);
      expect((first.hYear, first.hMonth, first.hDay), (1448, 9, 1));
      expect(hijriOn(ramadan.last, 0).hDay, ramadan.length);
      final after = ramadan.last.add(const Duration(days: 1));
      expect(hijriOn(after, 0).hMonth, 10);
    });

    test('inside Ramadan it is the current one, after it the next year', () {
      expect(ramadanDates(mid).first, ramadan.first);
      final shawwal = ramadan.last.add(const Duration(days: 2));
      expect(hijriOn(ramadanDates(shawwal).first, 0).hYear, 1449);
    });

    test('the day offset moves the month', () {
      final early = ramadanDates(today, adjust: 1);
      expect(early.first, ramadan.first.subtract(const Duration(days: 1)));
      final eve = ramadan.first.subtract(const Duration(days: 1));
      expect(isRamadan(eve), isFalse);
      expect(isRamadan(eve, adjust: 1), isTrue);
    });

    test('mode forces it on or off', () {
      expect(isRamadan(mid), isTrue);
      expect(isRamadan(today), isFalse);
      expect(isRamadan(today, mode: RamadanMode.on), isTrue);
      expect(isRamadan(mid, mode: RamadanMode.off), isFalse);
    });

    test('khatma length is what is left of Ramadan', () {
      expect(ramadanKhatmaDays(today), 30);
      expect(ramadanKhatmaDays(ramadan.first), ramadan.length);
      expect(ramadanKhatmaDays(mid), ramadan.length - 11);
      expect(ramadanKhatmaDays(ramadan.last), 3);
    });
  });

  test('imsakiya rows: imsak N minutes before fajr', () {
    final rows = imsakiya(s, today, imsakMinutes: 15);
    expect(
        rows.map((r) => r.day), [for (var i = 1; i <= ramadan.length; i++) i]);
    for (final r in rows) {
      expect(r.fajr.difference(r.imsak), const Duration(minutes: 15));
      expect(r.maghrib.isAfter(r.fajr), isTrue);
      expect(r.isha.isAfter(r.maghrib), isTrue);
    }
    expect(rows[11].date, mid);
  });

  group('countdown', () {
    final t = s.timesFor(mid);
    final imsak = t.fajr.subtract(const Duration(minutes: 10));

    test('before imsak: suhoor ends today', () {
      final f = fastTarget(s, imsak.subtract(const Duration(hours: 1)));
      expect(f.toIftar, isFalse);
      expect(f.at, imsak);
      expect(f.iftar, t.maghrib);
    });

    test('while fasting: iftar', () {
      final f = fastTarget(s, t.dhuhr);
      expect(f.toIftar, isTrue);
      expect(f.at, t.maghrib);
      expect(f.imsak, imsak);
    });

    test('after maghrib: tomorrow\'s imsak', () {
      final f = fastTarget(s, t.maghrib.add(const Duration(minutes: 1)));
      final tmr = s.timesFor(mid.add(const Duration(days: 1)));
      expect(f.toIftar, isFalse);
      expect(f.at, tmr.fajr.subtract(const Duration(minutes: 10)));
      expect(f.iftar, tmr.maghrib);
    });
  });

  group('alerts', () {
    const both = RamadanPrefs(suhoor: true, iftar: true);

    test('two a day for three days, ids in 500..529, none in the past', () {
      final now = mid.add(const Duration(hours: 12)); // after suhoor
      final plan = RamadanAlerts.plan(s, now, both);
      expect(plan, hasLength(5)); // today's iftar, then 2 + 2
      expect(plan.first.iftar, isTrue);
      expect(plan.every((a) => a.at.isAfter(now)), isTrue);
      final ids = plan.map((a) => a.id).toSet();
      expect(ids, hasLength(plan.length));
      for (final id in ids) {
        expect(
            id, inInclusiveRange(RamadanAlerts.baseId, RamadanAlerts.lastId));
      }
      final suhoor = plan.firstWhere((a) => !a.iftar);
      final fajr = s.timesFor(suhoor.at).fajr;
      expect(fajr.difference(suhoor.at), const Duration(minutes: 40));
    });

    test('only on real Ramadan days, never when off', () {
      expect(RamadanAlerts.plan(s, today, both), isEmpty);
      expect(RamadanAlerts.plan(s, today, both.copyWith(mode: RamadanMode.on)),
          isEmpty);
      expect(RamadanAlerts.plan(s, mid, both.copyWith(mode: RamadanMode.off)),
          isEmpty);
      // the last day: only that day's two
      expect(RamadanAlerts.plan(s, ramadan.last, both), hasLength(2));
    });

    test('each toggle on its own', () {
      final iftarOnly =
          RamadanAlerts.plan(s, mid, const RamadanPrefs(iftar: true));
      expect(iftarOnly.every((a) => a.iftar), isTrue);
      expect(iftarOnly, hasLength(3));
    });
  });
}
