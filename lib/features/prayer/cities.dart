import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/widgets.dart' show Locale;
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class City {
  final String name;
  final double lat, lng;

  /// IANA zone ("Asia/Riyadh"), so a city picked from far away shows its
  /// own clock. Null = the device's zone.
  final String? zone;

  /// Country / region, shown under online search results only.
  final String? detail;
  const City(this.name, this.lat, this.lng, [this.zone, this.detail]);

  bool samePlace(City o) => distanceKm(lat, lng, o.lat, o.lng) < 1;

  Map<String, Object?> toJson() =>
      {'name': name, 'lat': lat, 'lng': lng, 'zone': zone};

  factory City.fromJson(Map<String, dynamic> j) => City(j['name'] as String,
      (j['lat'] as num).toDouble(), (j['lng'] as num).toDouble(), j['zone'] as String?);
}

/// Any town by name. Two sources, merged:
/// - the phone's own geocoder (Apple / Google), which matches Arabic names
///   the way people type them ("بريدة" finds Buraydah, KSA);
/// - Open-Meteo's free geocoder, which also gives the time zone. Its Arabic
///   names carry tashkeel, so unvowelled queries miss many towns.
/// Only the typed text is sent. Empty on no network.
Future<List<City>> searchCitiesOnline(String q, String lang) async {
  if (q.trim().length < 2) return const [];
  final r = await Future.wait([_searchPhone(q, lang), _searchOpenMeteo(q, lang)]);
  final out = [...r[0]];
  for (final c in r[1]) {
    // same town from both: keep the phone's name, take Open-Meteo's zone
    final i = out.indexWhere((o) => distanceKm(o.lat, o.lng, c.lat, c.lng) < 15);
    if (i == -1) {
      out.add(c);
    } else if (out[i].zone == null) {
      final o = out[i];
      out[i] = City(o.name, o.lat, o.lng, c.zone, o.detail);
    }
  }
  return out;
}

Future<List<City>> _searchPhone(String q, String lang) async {
  try {
    final g = Geocoding(locale: Locale(lang));
    final hits = await g.locationFromAddress(q.trim()).timeout(const Duration(seconds: 8));
    final out = <City>[];
    for (final h in hits.take(5)) {
      final p = (await g.placemarkFromCoordinates(h.latitude, h.longitude)).firstOrNull;
      final name = [p?.locality, p?.subAdministrativeArea, p?.administrativeArea, q.trim()]
          .firstWhere((x) => x != null && x.isNotEmpty)!;
      final detail = [p?.administrativeArea, p?.country]
          .whereType<String>()
          .where((x) => x.isNotEmpty && x != name)
          .join('، ');
      out.add(City(name, h.latitude, h.longitude, null, detail));
    }
    return out;
  } catch (_) {
    return const []; // no match, offline, or no geocoder on this platform
  }
}

Future<List<City>> _searchOpenMeteo(String q, String lang) async {
  try {
    final r = await http
        .get(Uri.https('geocoding-api.open-meteo.com', '/v1/search',
            {'name': q.trim(), 'count': '15', 'language': lang, 'format': 'json'}))
        .timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) return const [];
    final list = (jsonDecode(r.body)['results'] as List?) ?? const [];
    return [
      for (final j in list.cast<Map<String, dynamic>>())
        City(
          j['name'] as String,
          (j['latitude'] as num).toDouble(),
          (j['longitude'] as num).toDouble(),
          j['timezone'] as String?,
          [j['admin1'], j['country']].whereType<String>().join('، '),
        ),
    ];
  } catch (_) {
    return const [];
  }
}

/// IANA zone at a point (Open-Meteo), for towns the phone's geocoder found.
Future<String?> zoneAt(double lat, double lng) async {
  try {
    final r = await http
        .get(Uri.https('api.open-meteo.com', '/v1/forecast', {
          'latitude': '$lat',
          'longitude': '$lng',
          'timezone': 'auto',
          'forecast_days': '1',
        }))
        .timeout(const Duration(seconds: 8));
    if (r.statusCode != 200) return null;
    return jsonDecode(r.body)['timezone'] as String?;
  } catch (_) {
    return null;
  }
}

/// For users who decline location, and to name a GPS position without a
/// geocoding service. City-centre coordinates; a few km off moves prayer
/// times by well under a minute.
const cities = <City>[
  City('القاهرة', 30.0444, 31.2357, 'Africa/Cairo'),
  City('الجيزة', 30.0131, 31.2089, 'Africa/Cairo'),
  City('الإسكندرية', 31.2001, 29.9187, 'Africa/Cairo'),
  City('بورسعيد', 31.2653, 32.3019, 'Africa/Cairo'),
  City('السويس', 29.9668, 32.5498, 'Africa/Cairo'),
  City('الإسماعيلية', 30.5965, 32.2715, 'Africa/Cairo'),
  City('المنصورة', 31.0409, 31.3785, 'Africa/Cairo'),
  City('طنطا', 30.7865, 31.0004, 'Africa/Cairo'),
  City('الزقازيق', 30.5877, 31.5020, 'Africa/Cairo'),
  City('دمياط', 31.4165, 31.8133, 'Africa/Cairo'),
  City('الفيوم', 29.3084, 30.8428, 'Africa/Cairo'),
  City('بني سويف', 29.0661, 31.0994, 'Africa/Cairo'),
  City('المنيا', 28.1099, 30.7503, 'Africa/Cairo'),
  City('أسيوط', 27.1809, 31.1837, 'Africa/Cairo'),
  City('سوهاج', 26.5591, 31.6957, 'Africa/Cairo'),
  City('قنا', 26.1551, 32.7160, 'Africa/Cairo'),
  City('الأقصر', 25.6872, 32.6396, 'Africa/Cairo'),
  City('أسوان', 24.0889, 32.8998, 'Africa/Cairo'),
  City('الغردقة', 27.2579, 33.8116, 'Africa/Cairo'),
  City('مرسى مطروح', 31.3543, 27.2373, 'Africa/Cairo'),
  City('العريش', 31.1316, 33.7984, 'Africa/Cairo'),
  City('شرم الشيخ', 27.9158, 34.3300, 'Africa/Cairo'),
  City('مكة المكرمة', 21.3891, 39.8579, 'Asia/Riyadh'),
  City('المدينة المنورة', 24.5247, 39.5692, 'Asia/Riyadh'),
  City('الرياض', 24.7136, 46.6753, 'Asia/Riyadh'),
  City('جدة', 21.4858, 39.1925, 'Asia/Riyadh'),
  City('الدمام', 26.4207, 50.0888, 'Asia/Riyadh'),
  City('دبي', 25.2048, 55.2708, 'Asia/Dubai'),
  City('أبوظبي', 24.4539, 54.3773, 'Asia/Dubai'),
  City('الكويت', 29.3759, 47.9774, 'Asia/Kuwait'),
  City('الدوحة', 25.2854, 51.5310, 'Asia/Qatar'),
  City('المنامة', 26.2285, 50.5860, 'Asia/Bahrain'),
  City('مسقط', 23.5880, 58.3829, 'Asia/Muscat'),
  City('عمّان', 31.9454, 35.9284, 'Asia/Amman'),
  City('القدس', 31.7683, 35.2137, 'Asia/Jerusalem'),
  City('بيروت', 33.8938, 35.5018, 'Asia/Beirut'),
  City('دمشق', 33.5138, 36.2765, 'Asia/Damascus'),
  City('بغداد', 33.3152, 44.3661, 'Asia/Baghdad'),
  City('الخرطوم', 15.5007, 32.5599, 'Africa/Khartoum'),
  City('طرابلس', 32.8872, 13.1913, 'Africa/Tripoli'),
  City('تونس', 36.8065, 10.1815, 'Africa/Tunis'),
  City('الجزائر', 36.7538, 3.0588, 'Africa/Algiers'),
  City('الرباط', 34.0209, -6.8416, 'Africa/Casablanca'),
  City('الدار البيضاء', 33.5731, -7.5898, 'Africa/Casablanca'),
  City('إسطنبول', 41.0082, 28.9784, 'Europe/Istanbul'),
  City('لندن', 51.5074, -0.1278, 'Europe/London'),
  City('باريس', 48.8566, 2.3522, 'Europe/Paris'),
  City('برلين', 52.5200, 13.4050, 'Europe/Berlin'),
  City('نيويورك', 40.7128, -74.0060, 'America/New_York'),
  City('تورونتو', 43.6532, -79.3832, 'America/Toronto'),
  City('كوالالمبور', 3.1390, 101.6869, 'Asia/Kuala_Lumpur'),
  City('جاكرتا', -6.2088, 106.8456, 'Asia/Jakarta'),
];

/// Great-circle distance in km.
double distanceKm(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371.0;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1), dLng = rad(lng2 - lng1);
  final a = math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLng / 2), 2);
  return 2 * r * math.asin(math.sqrt(a));
}

/// The listed city closest to a point, if one is within [maxKm].
City? nearestCity(double lat, double lng, {double maxKm = 50}) {
  City? best;
  var bestKm = double.infinity;
  for (final c in cities) {
    final d = distanceKm(lat, lng, c.lat, c.lng);
    if (d < bestKm) {
      bestKm = d;
      best = c;
    }
  }
  return bestKm <= maxKm ? best : null;
}

/// Display name of the saved place; kept apart from PrayerSettings so the
/// existing settings keys stay untouched. Also keeps the user's own list of
/// cities for manual mode.
class PlaceStore {
  static const _key = 'prayer_place';
  static const _savedKey = 'prayer_saved_places';

  static Future<List<City>> loadSaved() async {
    final raw = (await SharedPreferences.getInstance()).getString(_savedKey);
    if (raw == null) return [];
    try {
      return [
        for (final j in (jsonDecode(raw) as List).cast<Map<String, dynamic>>())
          City.fromJson(j)
      ];
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveSaved(List<City> list) async =>
      (await SharedPreferences.getInstance())
          .setString(_savedKey, jsonEncode([for (final c in list) c.toJson()]));

  static Future<String?> load() async =>
      (await SharedPreferences.getInstance()).getString(_key);

  static Future<void> save(String? name) async {
    final p = await SharedPreferences.getInstance();
    if (name == null) {
      await p.remove(_key);
    } else {
      await p.setString(_key, name);
    }
  }
}
