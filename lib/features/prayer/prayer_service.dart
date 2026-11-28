import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/prayer/prayer_widget.dart';
import 'package:untitled/l10n/l10n.dart';

// getters: names follow the UI language (also used by notifications)
Map<Prayer, String> get prayerNames => {
      Prayer.fajr: l10n.prayerFajr,
      Prayer.sunrise: l10n.prayerSunrise,
      Prayer.dhuhr: l10n.prayerDhuhr,
      Prayer.asr: l10n.prayerAsr,
      Prayer.maghrib: l10n.prayerMaghrib,
      Prayer.isha: l10n.prayerIsha,
    };

Map<CalculationMethod, String> get methodNames => {
      CalculationMethod.egyptian: l10n.prayerMethodEgyptian,
      CalculationMethod.umm_al_qura: l10n.prayerMethodUmmAlQura,
      CalculationMethod.muslim_world_league: l10n.prayerMethodMwl,
      CalculationMethod.karachi: l10n.prayerMethodKarachi,
      CalculationMethod.dubai: l10n.prayerMethodDubai,
      CalculationMethod.kuwait: l10n.prayerMethodKuwait,
      CalculationMethod.qatar: l10n.prayerMethodQatar,
      CalculationMethod.turkey: l10n.prayerMethodTurkey,
      CalculationMethod.north_america: l10n.prayerMethodNorthAmerica,
    };

class PrayerSettings {
  final double lat, lng;
  final CalculationMethod method;
  final Madhab madhab;
  final bool notify;
  const PrayerSettings(
      this.lat, this.lng, this.method, this.madhab, this.notify);

  Coordinates get coords => Coordinates(lat, lng);

  CalculationParameters get params => method.getParameters()..madhab = madhab;

  PrayerTimes timesFor(DateTime day) =>
      PrayerTimes(coords, DateComponents.from(day), params);
}

/// Next prayer from [now]; after isha it rolls to tomorrow's fajr.
(Prayer, DateTime) nextPrayer(PrayerSettings s, DateTime now) {
  final today = s.timesFor(now);
  final p = today.nextPrayerByDateTime(now);
  if (p != Prayer.none) return (p, today.timeForPrayer(p)!);
  final tomorrow = s.timesFor(DateTime(now.year, now.month, now.day + 1));
  return (Prayer.fajr, tomorrow.fajr);
}

class PrayerStore {
  static const _k = 'prayer_';

  /// Latest saved settings, so the home row follows refreshes made anywhere.
  static final current = ValueNotifier<PrayerSettings?>(null);

  static Future<PrayerSettings?> load() async {
    final p = await SharedPreferences.getInstance();
    final lat = p.getDouble('${_k}lat'), lng = p.getDouble('${_k}lng');
    if (lat == null || lng == null) return null;
    return current.value = PrayerSettings(
      lat,
      lng,
      CalculationMethod.values.byName(p.getString('${_k}method') ?? 'egyptian'),
      Madhab.values.byName(p.getString('${_k}madhab') ?? 'shafi'),
      p.getBool('${_k}notify') ?? false,
    );
  }

  static Future<void> save(PrayerSettings s) async {
    final p = await SharedPreferences.getInstance();
    await p.setDouble('${_k}lat', s.lat);
    await p.setDouble('${_k}lng', s.lng);
    await p.setString('${_k}method', s.method.name);
    await p.setString('${_k}madhab', s.madhab.name);
    await p.setBool('${_k}notify', s.notify);
    await scheduleAdhan(s);
    current.value = s;
    await PrayerWidget.push(s);
  }

  /// Re-reads the device location and saves it, keeping method/madhab/notify.
  static Future<(PrayerSettings?, String?)> refreshLocation() async {
    final (pos, err) = await locate();
    if (pos == null) return (null, err);
    final old = await load();
    final s = PrayerSettings(
      pos.latitude,
      pos.longitude,
      old?.method ?? CalculationMethod.egyptian,
      old?.madhab ?? Madhab.shafi,
      old?.notify ?? false,
    );
    await save(s);
    return (s, null);
  }

  /// Returns null with a user-facing reason if location isn't available.
  static Future<(Position?, String?)> locate() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return (null, l10n.prayerLocationOff);
    }
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      return (null, l10n.prayerLocationPermission);
    }
    // without a timeout this waits forever when no fix comes (e.g. Google
    // Location Accuracy off): fall back to the last known position
    Position? pos;
    try {
      pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
            timeLimit: Duration(seconds: 15)),
      );
    } catch (_) {
      pos = await Geolocator.getLastKnownPosition();
    }
    if (pos == null) return (null, l10n.prayerLocationFailed);
    return (pos, null);
  }

  static const _baseId = 200; // 200..249: 10 slots per day
  // ponytail: 5 days x 10 = 50 pending; iOS caps an app at 64 (daily ayah
  // takes 7). Re-planned on every launch, so they only lapse if the app
  // stays closed for 5 days.
  static const _days = 5;

  /// Plans, for each of the 5 prayers (no sunrise), a heads-up 5 minutes
  /// before and an alert at the time itself.
  static Future<void> scheduleAdhan(PrayerSettings s) async {
    for (var i = 0; i < _days * 10; i++) {
      await Notifications.cancel(_baseId + i);
    }
    if (!s.notify) return;
    final now = DateTime.now(), names = prayerNames;
    for (var d = 0; d < _days; d++) {
      final t = s.timesFor(DateTime(now.year, now.month, now.day + d));
      final list = [
        Prayer.fajr,
        Prayer.dhuhr,
        Prayer.asr,
        Prayer.maghrib,
        Prayer.isha
      ];
      for (var i = 0; i < list.length; i++) {
        final p = list[i], at = t.timeForPrayer(p)!;
        await Notifications.scheduleAt(
          id: _baseId + d * 10 + i,
          at: at.subtract(const Duration(minutes: 5)),
          title: l10n.prayerSoonTitle(names[p]!),
          body: l10n.prayerSoonBody,
          prayer: true,
        );
        await Notifications.scheduleAt(
          id: _baseId + d * 10 + 5 + i,
          at: at,
          title: l10n.prayerNowTitle(names[p]!),
          body: l10n.prayerNowBody,
          prayer: true,
        );
      }
    }
  }
}
