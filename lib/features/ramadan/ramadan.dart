import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/prayer/hijri_date.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/l10n/l10n.dart';

enum RamadanMode { auto, on, off }

/// The iftar dua (Abu Dawud), shown in Arabic in every UI language.
const iftarDua =
    'ذَهَبَ الظَّمَأُ، وَابْتَلَّتِ العُرُوقُ، وَثَبَتَ الأَجْرُ إِنْ شَاءَ اللَّهُ';

/// Hijri date of [day] as the app shows it (with the user's day offset).
HijriCalendar hijriOn(DateTime day, int adjust) =>
    HijriCalendar.fromDate(DateTime(day.year, day.month, day.day + adjust));

/// Whether Ramadan mode is on for [day]: forced on/off, or the Hijri month.
bool isRamadan(DateTime day,
        {int adjust = 0, RamadanMode mode = RamadanMode.auto}) =>
    switch (mode) {
      RamadanMode.on => true,
      RamadanMode.off => false,
      RamadanMode.auto => hijriOn(day, adjust).hMonth == 9,
    };

/// Device-calendar dates of this Ramadan, or of the next one once it is
/// over (so "on" can preview the coming month). Index 0 = 1 Ramadan.
List<DateTime> ramadanDates(DateTime now, {int adjust = 0}) {
  final h = hijriOn(now, adjust);
  final y = h.hMonth > 9 ? h.hYear + 1 : h.hYear;
  final cal = HijriCalendar();
  final first = cal.hijriToGregorian(y, 9, 1);
  return [
    for (var i = 0; i < cal.getDaysInMonth(y, 9); i++)
      DateTime(first.year, first.month, first.day + i - adjust),
  ];
}

DateTime imsakOf(PrayerTimes t, int minutes) =>
    t.fajr.subtract(Duration(minutes: minutes));

/// One imsakiya row.
class RamadanDay {
  final int day; // 1..30
  final DateTime date;
  final DateTime imsak, fajr, maghrib, isha;
  const RamadanDay(
      this.day, this.date, this.imsak, this.fajr, this.maghrib, this.isha);
}

List<RamadanDay> imsakiya(PrayerSettings s, DateTime now,
    {int adjust = 0, int imsakMinutes = 10}) {
  final dates = ramadanDates(now, adjust: adjust);
  return [
    for (var i = 0; i < dates.length; i++)
      () {
        final t = s.timesFor(dates[i]);
        return RamadanDay(i + 1, dates[i], imsakOf(t, imsakMinutes), t.fajr,
            t.maghrib, t.isha);
      }(),
  ];
}

/// What the Ramadan card counts down to: imsak before dawn and after
/// maghrib (then tomorrow's), iftar while fasting. [imsak] and [iftar] are
/// that fasting day's times.
({bool toIftar, DateTime at, DateTime imsak, DateTime iftar}) fastTarget(
    PrayerSettings s, DateTime now,
    {int imsakMinutes = 10}) {
  var t = s.timesFor(now);
  final imsak = imsakOf(t, imsakMinutes);
  if (now.isBefore(imsak)) {
    return (toIftar: false, at: imsak, imsak: imsak, iftar: t.maghrib);
  }
  if (now.isBefore(t.maghrib)) {
    return (toIftar: true, at: t.maghrib, imsak: imsak, iftar: t.maghrib);
  }
  t = s.timesFor(DateTime(now.year, now.month, now.day + 1));
  final next = imsakOf(t, imsakMinutes);
  return (toIftar: false, at: next, imsak: next, iftar: t.maghrib);
}

class RamadanPrefs {
  static const imsakOptions = [0, 5, 10, 15, 20];
  static const suhoorOptions = [15, 30, 45, 60];

  final RamadanMode mode;
  final int imsakMinutes;
  final bool suhoor, iftar;
  final int suhoorMinutes;
  const RamadanPrefs({
    this.mode = RamadanMode.auto,
    this.imsakMinutes = 10,
    this.suhoor = false,
    this.suhoorMinutes = 30,
    this.iftar = false,
  });

  RamadanPrefs copyWith(
          {RamadanMode? mode,
          int? imsakMinutes,
          bool? suhoor,
          int? suhoorMinutes,
          bool? iftar}) =>
      RamadanPrefs(
        mode: mode ?? this.mode,
        imsakMinutes: imsakMinutes ?? this.imsakMinutes,
        suhoor: suhoor ?? this.suhoor,
        suhoorMinutes: suhoorMinutes ?? this.suhoorMinutes,
        iftar: iftar ?? this.iftar,
      );

  static Future<RamadanPrefs> load() async {
    final p = await SharedPreferences.getInstance();
    return RamadanPrefs(
      mode: RamadanMode.values.asNameMap()[p.getString('ramadan_mode')] ??
          RamadanMode.auto,
      imsakMinutes: p.getInt('ramadan_imsak') ?? 10,
      suhoor: p.getBool('ramadan_suhoor') ?? false,
      suhoorMinutes: p.getInt('ramadan_suhoor_min') ?? 30,
      iftar: p.getBool('ramadan_iftar') ?? false,
    );
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('ramadan_mode', mode.name);
    await p.setInt('ramadan_imsak', imsakMinutes);
    await p.setBool('ramadan_suhoor', suhoor);
    await p.setInt('ramadan_suhoor_min', suhoorMinutes);
    await p.setBool('ramadan_iftar', iftar);
  }
}

/// Days for a "finish in Ramadan" khatma started [now]: what is left of
/// this Ramadan (today counts), or a full 30 when previewing outside it.
int ramadanKhatmaDays(DateTime now, {int adjust = 0}) {
  final h = hijriOn(now, adjust);
  if (h.hMonth != 9) return 30;
  final left = ramadanDates(now, adjust: adjust).length - h.hDay + 1;
  return left < 3 ? 3 : left; // the khatma screen's shortest plan
}

/// Home-screen switch, plus the prefs the Ramadan widgets read.
class Ramadan {
  static final active = ValueNotifier<bool>(false);
  static var prefs = const RamadanPrefs();
  static var adjust = 0;

  /// Call at start, on resume and after the prefs or Hijri offset change.
  static Future<void> refresh() async {
    prefs = await RamadanPrefs.load();
    adjust = await HijriDate.loadAdjust();
    active.value = isRamadan(DateTime.now(), adjust: adjust, mode: prefs.mode);
  }
}

/// One planned suhoor reminder or iftar notification.
typedef RamadanAlert = ({int id, DateTime at, bool iftar});

/// Suhoor/iftar notifications for the next few days. Ids 500..529 are
/// Ramadan's (adhan 200..299, 400..449 taken). Only real Ramadan days get
/// them: "on" previews the screens, it doesn't fast early.
class RamadanAlerts {
  static const baseId = 500, lastId = 529;
  static const days = 3; // iOS keeps 64 pending for the whole app

  static List<RamadanAlert> plan(PrayerSettings s, DateTime now, RamadanPrefs p,
      {int adjust = 0}) {
    final out = <RamadanAlert>[];
    if (p.mode == RamadanMode.off || !(p.suhoor || p.iftar)) return out;
    for (var d = 0; d < days; d++) {
      final day = DateTime(now.year, now.month, now.day + d);
      if (!isRamadan(day, adjust: adjust)) continue;
      final t = s.timesFor(day);
      final suhoor = imsakOf(t, p.imsakMinutes)
          .subtract(Duration(minutes: p.suhoorMinutes));
      if (p.suhoor && suhoor.isAfter(now)) {
        out.add((id: baseId + d * 2, at: suhoor, iftar: false));
      }
      if (p.iftar && t.maghrib.isAfter(now)) {
        out.add((id: baseId + d * 2 + 1, at: t.maghrib, iftar: true));
      }
    }
    return out;
  }

  /// Idempotent: clears the range, then plans again. Runs inside
  /// AdhanScheduler's queue, so every adhan replan also rolls this window.
  static Future<void> scheduleFor(PrayerSettings s) async {
    await Notifications.cancelPendingInRange(baseId, lastId);
    final p = await RamadanPrefs.load();
    final alerts =
        plan(s, DateTime.now(), p, adjust: await HijriDate.loadAdjust());
    if (alerts.isEmpty) return;
    final exact = await Notifications.canScheduleExact();
    for (final a in alerts) {
      await Notifications.scheduleAdhan(
        id: a.id,
        at: a.at,
        title: a.iftar
            ? l10n.ramadanIftarNotifTitle
            : l10n.ramadanSuhoorNotifTitle,
        body: a.iftar
            ? l10n.ramadanIftarNotifBody
            : l10n.ramadanSuhoorNotifBody('${p.suhoorMinutes}'),
        exact: exact,
        channel: a.iftar ? PrayerChannel.notify : PrayerChannel.reminder,
      );
    }
  }
}
