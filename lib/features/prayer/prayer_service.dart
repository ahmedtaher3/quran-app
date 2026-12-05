import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:untitled/features/prayer/prayer_widget.dart';
import 'package:untitled/l10n/l10n.dart';
import 'package:untitled/features/prayer/adhan_scheduler.dart';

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

  /// IANA zone of a city the user picked by hand; null = automatic mode
  /// (GPS place, device clock). Manual places always carry a zone.
  final String? zone;
  const PrayerSettings(
      this.lat, this.lng, this.method, this.madhab, this.notify, {this.zone});

  bool get auto => zone == null;

  PrayerSettings copyWith({CalculationMethod? method, Madhab? madhab, bool? notify}) =>
      PrayerSettings(lat, lng, method ?? this.method, madhab ?? this.madhab,
          notify ?? this.notify, zone: zone);

  /// [t] on the place's own wall clock, for display: Riyadh's isha reads
  /// 18:xx even on a phone set to Cairo time.
  // ponytail: "today" is still the device's date, so far zones can show
  // the neighbouring day's times for a few hours around midnight.
  DateTime wall(DateTime t) {
    if (zone == null) return t.toLocal();
    try {
      return tz.TZDateTime.from(t, tz.getLocation(zone!));
    } catch (_) {
      return t.toLocal(); // zone db not loaded (tests) or unknown name
    }
  }

  Coordinates get coords => Coordinates(lat, lng);

  CalculationParameters get params => method.getParameters()..madhab = madhab;

  PrayerTimes timesFor(DateTime day) =>
      PrayerTimes(coords, DateComponents.from(day), params);
}

/// The five obligatory prayers, in order. Sunrise is shown for reference
/// but is never "the next prayer" and never gets an adhan.
const fivePrayers = [
  Prayer.fajr,
  Prayer.dhuhr,
  Prayer.asr,
  Prayer.maghrib,
  Prayer.isha,
];

/// Next prayer from [now]; after isha it rolls to tomorrow's fajr.
/// Between fajr and sunrise this is dhuhr, not sunrise.
(Prayer, DateTime) nextPrayer(PrayerSettings s, DateTime now) {
  final today = s.timesFor(now);
  for (final p in fivePrayers) {
    final at = today.timeForPrayer(p)!;
    if (at.isAfter(now)) return (p, at);
  }
  final tomorrow = s.timesFor(DateTime(now.year, now.month, now.day + 1));
  return (Prayer.fajr, tomorrow.fajr);
}

/// Latest prayer whose time has come; before fajr it is yesterday's isha.
(Prayer, DateTime) previousPrayer(PrayerSettings s, DateTime now) {
  final today = s.timesFor(now);
  for (final p in fivePrayers.reversed) {
    final at = today.timeForPrayer(p)!;
    if (!at.isAfter(now)) return (p, at);
  }
  final yesterday = s.timesFor(DateTime(now.year, now.month, now.day - 1));
  return (Prayer.isha, yesterday.isha);
}

/// Share of the time between the previous and the next prayer already
/// gone, 0..1.
double prayerProgress(PrayerSettings s, DateTime now) {
  final (_, from) = previousPrayer(s, now);
  final (_, to) = nextPrayer(s, now);
  final total = to.difference(from).inSeconds;
  if (total <= 0) return 0;
  return (now.difference(from).inSeconds / total).clamp(0.0, 1.0);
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
      zone: p.getString('${_k}zone'),
    );
  }

  static Future<void> save(PrayerSettings s) async {
    final p = await SharedPreferences.getInstance();
    await p.setDouble('${_k}lat', s.lat);
    await p.setDouble('${_k}lng', s.lng);
    await p.setString('${_k}method', s.method.name);
    await p.setString('${_k}madhab', s.madhab.name);
    await p.setBool('${_k}notify', s.notify);
    if (s.zone == null) {
      await p.remove('${_k}zone');
    } else {
      await p.setString('${_k}zone', s.zone!);
    }
    current.value = s;
    // a notification or widget failure must not undo a saved setting
    try {
      await scheduleAdhan(s);
      await PrayerWidget.push(s);
    } catch (e) {
      debugPrint('prayer replan failed: $e');
    }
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

  /// Plans the adhan window for [s]; see [AdhanScheduler].
  static Future<void> scheduleAdhan(PrayerSettings s) =>
      AdhanScheduler.scheduleFor(s);
}
