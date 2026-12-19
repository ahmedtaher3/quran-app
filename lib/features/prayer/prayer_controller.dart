import 'package:adhan/adhan.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:geolocator/geolocator.dart';
import 'package:untitled/core/notifications.dart';
import 'package:untitled/features/prayer/adhan_prefs.dart';
import 'package:untitled/features/prayer/adhan_scheduler.dart';
import 'package:untitled/features/prayer/cities.dart';
import 'package:untitled/features/prayer/hijri_date.dart';
import 'package:untitled/features/ramadan/ramadan.dart';
import 'package:untitled/features/prayer/prayer_background.dart';
import 'package:untitled/features/prayer/prayer_clock.dart';
import 'package:untitled/features/prayer/prayer_service.dart';
import 'package:untitled/features/prayer/qibla_sensor.dart';
import 'package:untitled/features/prayer/widget_sync.dart';
import 'package:untitled/l10n/l10n.dart';

/// More than [km] from the saved place: in automatic mode the place
/// follows the phone (travel).
bool isFarFrom(PrayerSettings s, double lat, double lng, {double km = 25}) =>
    distanceKm(s.lat, s.lng, lat, lng) > km;

/// State of the prayer screen and its settings screen, which both listen
/// to it. Same plain ChangeNotifier style as AppSettings.
class PrayerController extends ChangeNotifier with WidgetsBindingObserver {
  PrayerSettings? settings;
  String? place;
  int hijriAdjust = 0;
  bool loaded = false;
  bool locating = false;

  /// The user's own cities for manual mode.
  List<City> saved = const [];
  bool exactOk = true;
  String? error;
  double declination = 0;
  Map<Prayer, PrayerAlert> alerts = const {};
  PrayerClock? clock;
  bool _disposed = false;

  PrayerAlert alertFor(Prayer p) => alerts[p] ?? const PrayerAlert();

  Future<void> setAlert(Prayer p, PrayerAlert a) async {
    alerts = {...alerts, p: a};
    _notify();
    await AdhanPrefs.save(p, a);
    final s = settings;
    if (s != null) await AdhanScheduler.scheduleFor(s);
  }

  Future<void> init() async {
    WidgetsBinding.instance.addObserver(this);
    final s = await PrayerStore.load();
    place = await PlaceStore.load();
    saved = await PlaceStore.loadSaved();
    hijriAdjust = await HijriDate.loadAdjust();
    alerts = await AdhanPrefs.load();
    loaded = true;
    if (s != null) {
      _apply(s);
      refreshExact();
      _checkMoved(s);
    }
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  void _apply(PrayerSettings s) {
    if (_disposed) return; // screen closed while loading or locating
    final newPlace =
        settings == null || settings!.lat != s.lat || settings!.lng != s.lng;
    settings = s;
    if (clock == null) {
      clock = PrayerClock(s)..start();
    } else {
      clock!.settings = s;
    }
    if (newPlace) {
      QiblaSensor.declination(s.lat, s.lng).then((d) {
        declination = d;
        _notify();
      });
    }
    _notify();
  }

  /// Back from the "Alarms & reminders" page, or after a settings change.
  Future<void> refreshExact() async {
    final ok = await Notifications.canScheduleExact();
    if (ok != exactOk) {
      exactOk = ok;
      _notify();
    }
    await AdhanScheduler.ensureFresh();
  }

  Future<void> locate() async {
    locating = true;
    error = null;
    _notify();
    final (pos, err) = await PrayerStore.locate();
    locating = false;
    if (pos == null) {
      error = err;
      _notify();
      return;
    }
    await _saveLocation(pos.latitude, pos.longitude,
        nearestCity(pos.latitude, pos.longitude)?.name);
  }

  /// Manual mode: [c] becomes the place (and joins the saved list).
  Future<void> useCity(City c) async {
    final zone = c.zone ?? await zoneAt(c.lat, c.lng) ?? await _deviceZone();
    if (!saved.any(c.samePlace)) {
      saved = [...saved, City(c.name, c.lat, c.lng, zone)];
      await PlaceStore.saveSaved(saved);
    }
    await _saveLocation(c.lat, c.lng, c.name, zone: zone);
  }

  Future<void> removeSaved(City c) async {
    saved = saved.where((x) => !x.samePlace(c)).toList();
    _notify();
    await PlaceStore.saveSaved(saved);
  }

  bool isCurrent(City c) {
    final s = settings;
    return s != null && !s.auto && distanceKm(s.lat, s.lng, c.lat, c.lng) < 1;
  }

  /// On: follow the GPS. Off: keep the place as it is, as a saved city.
  Future<void> setAuto(bool on) async {
    final s = settings;
    if (s == null || on == s.auto) return;
    if (on) return locate();
    await useCity(City(place ?? l10n.prayerCurrentLocation, s.lat, s.lng));
  }

  static Future<String?> _deviceZone() async {
    try {
      return (await FlutterTimezone.getLocalTimezone()).identifier;
    } catch (_) {
      return 'UTC'; // ponytail: manual mode needs some zone; UTC only if the plugin fails
    }
  }

  Future<void> _saveLocation(double lat, double lng, String? name,
      {String? zone}) async {
    final old = settings;
    final (method, madhab) =
        old == null ? await methodAt(lat, lng) : (old.method, old.madhab);
    final s = PrayerSettings(lat, lng, method, madhab, old?.notify ?? true,
        zone: zone);
    place = name;
    error = null;
    _apply(s); // show the new times now; scheduling can take a while
    await PlaceStore.save(name);
    await PrayerStore.save(s);
    WidgetSync.update(); // place name changed after the replan
    if (old == null) PrayerBackground.ensurePeriodic();
  }

  Future<void> update(PrayerSettings s) async {
    if (s.notify && !(settings?.notify ?? false)) {
      await Notifications.requestPermission();
    }
    _apply(s);
    await PrayerStore.save(s);
    refreshExact();
  }

  Future<void> setHijriAdjust(int days) async {
    hijriAdjust = days.clamp(-HijriDate.maxAdjust, HijriDate.maxAdjust);
    _notify();
    await HijriDate.saveAdjust(hijriAdjust);
    await WidgetSync.update();
    // the month may start a day earlier or later
    Ramadan.refresh();
    if (settings != null) await AdhanScheduler.scheduleFor(settings!);
  }

  /// Automatic mode only: follows the phone to a new town, using the last
  /// fix the system already has; never asks for permission.
  Future<void> _checkMoved(PrayerSettings s) async {
    if (!s.auto) return;
    try {
      final p = await Geolocator.checkPermission();
      if (p != LocationPermission.whileInUse && p != LocationPermission.always) {
        return;
      }
      final last = await Geolocator.getLastKnownPosition();
      if (last != null && isFarFrom(s, last.latitude, last.longitude)) {
        await _saveLocation(last.latitude, last.longitude,
            nearestCity(last.latitude, last.longitude)?.name);
      }
    } catch (_) {
      // no last fix or service off: nothing to suggest
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && settings != null) refreshExact();
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    clock?.dispose();
    super.dispose();
  }
}
