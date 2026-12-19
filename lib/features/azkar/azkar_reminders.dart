import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

/// Reminder choices: morning/evening azkar at a time of day, and the
/// salawat reminder every [salawatEvery] minutes between two hours.
class AzkarPrefs {
  bool morningOn = false;
  int morningMinute = 7 * 60; // minutes after midnight
  bool eveningOn = false;
  int eveningMinute = 17 * 60;
  bool salawatOn = true;
  int salawatEvery = 60;
  int salawatFrom = 8;
  int salawatTo = 22;
  bool salawatSilent = false; // Android: sound even when the phone is silent
  bool afterPrayerOn = false; // a nudge some minutes after each adhan

  static Future<AzkarPrefs> load() async {
    final p = await SharedPreferences.getInstance();
    return AzkarPrefs()
      ..morningOn = p.getBool('azkar_morning_on') ?? false
      ..morningMinute = p.getInt('azkar_morning_at') ?? 7 * 60
      ..eveningOn = p.getBool('azkar_evening_on') ?? false
      ..eveningMinute = p.getInt('azkar_evening_at') ?? 17 * 60
      ..salawatOn = p.getBool('salawat_on') ?? true
      ..salawatEvery = p.getInt('salawat_every') ?? 60
      ..salawatFrom = p.getInt('salawat_from') ?? 8
      ..salawatTo = p.getInt('salawat_to') ?? 22
      ..salawatSilent = p.getBool('salawat_silent') ?? false
      ..afterPrayerOn = p.getBool('azkar_after_prayer_on') ?? false;
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('azkar_morning_on', morningOn);
    await p.setInt('azkar_morning_at', morningMinute);
    await p.setBool('azkar_evening_on', eveningOn);
    await p.setInt('azkar_evening_at', eveningMinute);
    await p.setBool('salawat_on', salawatOn);
    await p.setInt('salawat_every', salawatEvery);
    await p.setInt('salawat_from', salawatFrom);
    await p.setInt('salawat_to', salawatTo);
    await p.setBool('salawat_silent', salawatSilent);
    await p.setBool('azkar_after_prayer_on', afterPrayerOn);
  }
}

/// Notification ids 400..449 are reserved for azkar: 400/401 for the daily
/// morning/evening reminders, 410..449 for salawat.
///
/// iOS keeps at most 64 pending notifications for the whole app and the
/// adhan window already takes a big share, so salawat never has more than
/// [salawatBudget] pending. It plans only the next batch, and every app
/// start, resume and background run refills it the way `AdhanScheduler`
/// does: cancel what is pending in the range, then plan again.
class AzkarReminders {
  static const morningId = 400;
  static const eveningId = 401;
  static const salawatBaseId = 410;
  static const salawatLastId = 449;
  static const salawatBudget = 20;
  static const salawatIntervals = [15, 30, 60, 120];

  static const salawatTitle = 'صَلِّ عَلَى النَّبِيِّ ﷺ';
  static const salawatBody =
      'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ';

  /// Upcoming salawat times after [now]: every [everyMinutes] counted from
  /// [fromHour]:00 up to and including [toHour]:00, day after day, at most
  /// [budget] of them. Slots sit on the same clock times every day, so a
  /// refill never shifts them.
  static List<DateTime> planSalawat(DateTime now,
      {required int everyMinutes,
      required int fromHour,
      required int toHour,
      int budget = salawatBudget}) {
    final out = <DateTime>[];
    // ponytail: no overnight windows (to <= from); the picker never offers them
    if (everyMinutes <= 0 || toHour <= fromHour) return out;
    for (var d = 0; out.length < budget && d <= budget; d++) {
      final end = DateTime(now.year, now.month, now.day + d, toHour);
      for (var k = 0; out.length < budget; k++) {
        // the DateTime constructor rolls minutes over, and keeps wall-clock
        // times right across a DST change (adding a Duration would not)
        final t = DateTime(
            now.year, now.month, now.day + d, fromHour, k * everyMinutes);
        if (t.isAfter(end)) break;
        if (t.isAfter(now)) out.add(t);
      }
    }
    return out;
  }

  /// Morning/evening reminders; they repeat daily on their own, so this
  /// runs only on a settings or language change.
  static Future<void> syncDaily([AzkarPrefs? prefs]) async {
    final p = prefs ?? await AzkarPrefs.load();
    Future<void> one(int id, bool on, int minute, String title) => on
        ? Notifications.scheduleDaily(
            id: id,
            hour: minute ~/ 60,
            minute: minute % 60,
            title: title,
            body: l10n.azkarReminderBody,
            details: Notifications.azkarDetails,
          )
        : Notifications.cancel(id);
    await one(morningId, p.morningOn, p.morningMinute, l10n.azkarMorning);
    await one(eveningId, p.eveningOn, p.eveningMinute, l10n.azkarEvening);
  }

  // start, resume, the settings screen and the background job can overlap;
  // one after another so an older plan never lands after a newer one
  static Future<void> _queue = Future.value();

  static Future<void> refillSalawat() {
    final run = _queue.then((_) => _refillSalawat());
    _queue = run.catchError((_) {});
    return run;
  }

  static Future<void> _refillSalawat() async {
    await Notifications.cancelPendingInRange(salawatBaseId, salawatLastId);
    await Notifications.dropOldSalawatChannel(); // ponytail: no-op once gone
    final p = await AzkarPrefs.load();
    if (!p.salawatOn) return;
    final times = planSalawat(DateTime.now(),
        everyMinutes: p.salawatEvery,
        fromHour: p.salawatFrom,
        toHour: p.salawatTo);
    for (var i = 0; i < times.length; i++) {
      await Notifications.scheduleAt(
        id: salawatBaseId + i,
        at: times[i],
        title: salawatTitle,
        body: salawatBody,
        details: Notifications.salawatDetails(evenSilent: p.salawatSilent),
      );
    }
  }
}

/// "After-prayer azkar" nudge [delay] after each of the five prayers, over
/// the next [days] days. Rolls with the adhan window ([AdhanScheduler] calls
/// it), and stays small because iOS keeps only 64 pending notifications.
class AfterPrayerReminder {
  static const baseId = 280;
  static const lastId = 289;
  static const days = 2;
  static const delay = Duration(minutes: 10);

  static List<DateTime> plan(PrayerSettings s, DateTime now) => [
        for (var d = 0; d < days; d++)
          for (final p in fivePrayers)
            s.dayTimes(now, d).timeForPrayer(p)!
                .add(delay),
      ].where((t) => t.isAfter(now)).toList();

  static Future<void> scheduleFor(PrayerSettings s) async {
    await Notifications.cancelPendingInRange(baseId, lastId);
    if (!(await AzkarPrefs.load()).afterPrayerOn) return;
    final times = plan(s, DateTime.now());
    for (var i = 0; i < times.length && baseId + i <= lastId; i++) {
      await Notifications.scheduleAt(
        id: baseId + i,
        at: times[i],
        title: l10n.azkarAfterPrayer,
        body: l10n.azkarAfterPrayerBody,
        details: Notifications.azkarDetails,
      );
    }
  }
}
