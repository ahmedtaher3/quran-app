import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/azkar/azkar_data.dart';
import 'package:untitled/features/azkar/azkar_reminders.dart';

void main() {
  List<DateTime> plan(DateTime now, int every,
          {int from = 8, int to = 22, int? budget}) =>
      AzkarReminders.planSalawat(now,
          everyMinutes: every,
          fromHour: from,
          toHour: to,
          budget: budget ?? AzkarReminders.salawatBudget);

  test('starts at the next slot inside the window, on clock-aligned times', () {
    final t = plan(DateTime(2026, 12, 5, 10, 7), 30);
    expect(t.first, DateTime(2026, 12, 5, 10, 30));
    expect(t[1], DateTime(2026, 12, 5, 11));
    expect(t.length, AzkarReminders.salawatBudget);
  });

  test('before the window: first slot is the start hour', () {
    expect(plan(DateTime(2026, 12, 5, 3), 60).first, DateTime(2026, 12, 5, 8));
  });

  test('end hour is included, then it rolls to the next morning', () {
    final t = plan(DateTime(2026, 12, 5, 21, 10), 30);
    expect(t.take(3), [
      DateTime(2026, 12, 5, 21, 30),
      DateTime(2026, 12, 5, 22),
      DateTime(2026, 12, 6, 8),
    ]);
  });

  test('a slot exactly at now is skipped', () {
    expect(plan(DateTime(2026, 12, 5, 9), 60).first, DateTime(2026, 12, 5, 10));
  });

  test('never more than the budget, ids stay inside the reserved range', () {
    for (final every in AzkarReminders.salawatIntervals) {
      final t = plan(DateTime(2026, 12, 5, 0), every);
      expect(t.length, AzkarReminders.salawatBudget);
      expect(t, orderedEquals([...t]..sort()));
    }
    expect(AzkarReminders.salawatBaseId + AzkarReminders.salawatBudget - 1,
        lessThanOrEqualTo(AzkarReminders.salawatLastId));
    // the adhan window owns 200..299
    expect(AzkarReminders.morningId, greaterThan(299));
  });

  test('two-hour interval spans several days within the budget', () {
    final t = plan(DateTime(2026, 12, 5, 23), 120); // 8,10,...,22 = 8 a day
    expect(t.first, DateTime(2026, 12, 6, 8));
    expect(t.last, DateTime(2026, 12, 8, 14));
  });

  test('empty or inverted window plans nothing', () {
    expect(plan(DateTime(2026, 12, 5, 9), 30, from: 22, to: 8), isEmpty);
    expect(plan(DateTime(2026, 12, 5, 9), 30, budget: 0), isEmpty);
  });

  test('every category has content with positive counts', () {
    for (final c in AzkarCategory.values) {
      expect(azkar[c], isNotEmpty);
      expect(azkar[c]!.every((d) => d.count > 0 && d.text.isNotEmpty), isTrue);
    }
  });
}
