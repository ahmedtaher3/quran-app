import 'package:adhan/adhan.dart';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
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
      CalculationMethod.singapore: l10n.prayerMethodSingapore,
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

  /// Times for the place's own date, [plus] days from [now]'s: a city far
  /// from the phone's zone shows its today, not the phone's.
  PrayerTimes dayTimes(DateTime now, [int plus = 0]) {
    final w = wall(now);
    return timesFor(DateTime(w.year, w.month, w.day + plus));
  }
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
  final today = s.dayTimes(now);
  for (final p in fivePrayers) {
    final at = today.timeForPrayer(p)!;
    if (at.isAfter(now)) return (p, at);
  }
  final tomorrow = s.dayTimes(now, 1);
  return (Prayer.fajr, tomorrow.fajr);
}

/// Latest prayer whose time has come; before fajr it is yesterday's isha.
(Prayer, DateTime) previousPrayer(PrayerSettings s, DateTime now) {
  final today = s.dayTimes(now);
  for (final p in fivePrayers.reversed) {
    final at = today.timeForPrayer(p)!;
    if (!at.isAfter(now)) return (p, at);
  }
  final yesterday = s.dayTimes(now, -1);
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
      p.getBool('${_k}notify') ?? true, // adhan on unless turned off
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
    final (method, madhab) = old == null
        ? await methodAt(pos.latitude, pos.longitude)
        : (old.method, old.madhab);
    final s = PrayerSettings(
        pos.latitude, pos.longitude, method, madhab, old?.notify ?? true);
    await save(s);
    return (s, null);
  }

  /// Returns null with a user-facing reason if location isn't available.
  /// [quick]: take the phone's last fix when it has one (instant) instead
  /// of waiting up to 15 s for a fresh one; for the first-run setup.
  static Future<(Position?, String?)> locate({bool quick = false}) async {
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
    Position? pos = quick ? await Geolocator.getLastKnownPosition() : null;
    if (pos != null) return (pos, null);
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

/// The calculation method and asr madhab used in the country at
/// [lat],[lng]: each country's official authority where adhan has it,
/// Muslim World League elsewhere. Offline, the phone's region decides.
Future<(CalculationMethod, Madhab)> methodAt(double lat, double lng) async {
  String? cc;
  try {
    cc = (await Geocoding()
            .placemarkFromCoordinates(lat, lng)
            .timeout(const Duration(seconds: 8)))
        .firstOrNull
        ?.isoCountryCode;
  } catch (_) {}
  return cc == null ? methodForRegion() : methodForCountry(cc.toUpperCase());
}

/// Instant guess from the phone's region setting, before geocoding answers.
(CalculationMethod, Madhab) methodForRegion() =>
    methodForCountry(PlatformDispatcher.instance.locale.countryCode?.toUpperCase());

(CalculationMethod, Madhab) methodForCountry(String? cc) {
  const hanafi = {'PK', 'IN', 'BD', 'AF', 'TR'};
  final m = switch (cc) {
    'EG' || 'SD' || 'SS' || 'LY' || 'SY' || 'LB' || 'IQ' || 'JO' || 'PS' =>
      CalculationMethod.egyptian,
    'SA' || 'YE' || 'OM' || 'BH' => CalculationMethod.umm_al_qura,
    'AE' => CalculationMethod.dubai,
    'KW' => CalculationMethod.kuwait,
    'QA' => CalculationMethod.qatar,
    'TR' => CalculationMethod.turkey,
    'US' || 'CA' => CalculationMethod.north_america,
    'PK' || 'IN' || 'BD' || 'AF' => CalculationMethod.karachi,
    'MY' || 'SG' || 'ID' || 'BN' => CalculationMethod.singapore,
    _ => CalculationMethod.muslim_world_league,
  };
  return (m, hanafi.contains(cc) ? Madhab.hanafi : Madhab.shafi);
}
