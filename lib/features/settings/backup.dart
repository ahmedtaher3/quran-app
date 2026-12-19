import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

/// One JSON file with the user's own data, to carry it to a new phone.
/// Content tables and caches are left out: the app rebuilds or refetches them.
const backupFormat = 1;
const backupMarker = 'path-to-quran';
const backupTables = ['bookmarks', 'reading_log', 'hifz_cards'];

// ponytail: an allowlist, so caches and new device-only keys stay out by
// default; a new user setting has to be added here to be backed up.
const _prefKeys = {
  // look and reader
  'theme', 'quran_font', 'quran_size', 'flow_reading', 'reading_mode',
  'language',
  // recitation
  'reciter', 'play_speed', 'repeat_each', 'loop_range',
  // where reading stopped (per sura under last_ayah_<n>)
  'global_last_sura', 'global_last_ayah_id',
  'khatma', 'khatma_completed_count', 'quiz_best', 'tafsir_source',
  'recite_help', 'recite_help_delay', 'recite_lenient', 'recite_talqeen',
  'daily_ayah_on', 'daily_ayah_hour',
  'prayer_lat', 'prayer_lng', 'prayer_method', 'prayer_madhab',
  'prayer_notify', 'prayer_place', 'prayer_hijri_adj',
  'prayer_zone', 'prayer_saved_places',
  // azkar, salawat and Ramadan reminders
  'azkar_morning_on', 'azkar_morning_at', 'azkar_evening_on',
  'azkar_evening_at', 'salawat_on', 'salawat_every', 'salawat_from',
  'salawat_to', 'salawat_silent', 'azkar_after_prayer_on', 'ramadan_mode', 'ramadan_imsak', 'ramadan_suhoor',
  'ramadan_suhoor_min', 'ramadan_iftar',
  'adhan_sound_all', 'adhan_sound_fajr',
};
const _prefPrefixes = ['last_ayah_', 'prayer_alert_'];

/// Whether a SharedPreferences entry goes into a backup (and may come back
/// from one). Left out: caches, one-time flags and phone-specific state
/// (prayer_last_reschedule, prayer_exact_mode, update_*, adhan_catalog_cache,
/// first_launch, review_asked).
bool backupKeepsPref(String key, Object? value) {
  if (value is! bool &&
      value is! int &&
      value is! double &&
      value is! String &&
      value is! List<String>) {
    return false;
  }
  if (key.startsWith('adhan_sound_')) {
    // a picked or downloaded voice is a file on this phone only; the
    // default tone / "same as the others" travel fine
    try {
      final kind = (jsonDecode(value as String) as Map)['kind'];
      return kind == 'system' || kind == 'same';
    } catch (_) {
      return false;
    }
  }
  return _prefKeys.contains(key) || _prefPrefixes.any(key.startsWith);
}

String backupFileName(DateTime d) =>
    'path-to-quran-backup-${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}.json';

/// A newer app wrote this backup; ours may not understand it.
class BackupTooNew implements Exception {}

class BackupData {
  final DateTime createdAt;
  final String appVersion;
  final Map<String, Object> prefs;
  final Map<String, List<Map<String, Object?>>> tables;

  const BackupData(
      {required this.createdAt,
      this.appVersion = '',
      required this.prefs,
      required this.tables});

  int get bookmarks => tables['bookmarks']!.length;
  int get hifzCards => tables['hifz_cards']!.length;
  int get readingDays =>
      tables['reading_log']!.map((r) => r['day']).toSet().length;

  String toJson() => jsonEncode({
        'app': backupMarker,
        'format': backupFormat,
        'appVersion': appVersion,
        'createdAt': createdAt.toIso8601String(),
        'prefs': prefs,
        'tables': tables,
      });

  /// Throws [FormatException] for anything that isn't our backup, and
  /// [BackupTooNew] for a format this version doesn't know yet.
  static BackupData parse(String source) {
    final j = jsonDecode(source);
    if (j is! Map || j['app'] != backupMarker || j['format'] is! int) {
      throw const FormatException('not a backup');
    }
    if (j['format'] > backupFormat) throw BackupTooNew();
    final prefs = j['prefs'], tables = j['tables'];
    final createdAt = DateTime.tryParse('${j['createdAt']}');
    if (prefs is! Map || tables is! Map || createdAt == null) {
      throw const FormatException('bad shape');
    }
    return BackupData(
      createdAt: createdAt,
      appVersion: '${j['appVersion'] ?? ''}',
      prefs: {
        for (final e in prefs.entries)
          if (_prefValue(e.value) case final v?
              when backupKeepsPref('${e.key}', v))
            '${e.key}': v,
      },
      tables: {
        for (final t in backupTables)
          t: switch (tables[t]) {
            null => <Map<String, Object?>>[],
            final List rows when rows.every((r) => r is Map) => [
                for (final Map r in rows) r.cast<String, Object?>()
              ],
            _ => throw const FormatException('bad rows'),
          },
      },
    );
  }

  /// JSON lists come back as `List<dynamic>`; prefs only store string lists.
  static Object? _prefValue(Object? v) => v is List
      ? (v.every((e) => e is String) ? v.cast<String>().toList() : null)
      : v;
}

Future<BackupData> collectBackup(Database db, SharedPreferences p,
        {required String appVersion, required DateTime now}) async =>
    BackupData(
      createdAt: now,
      appVersion: appVersion,
      prefs: {
        for (final k in p.getKeys())
          if (backupKeepsPref(k, p.get(k))) k: p.get(k)!,
      },
      tables: {for (final t in backupTables) t: await db.query(t)},
    );

/// Replaces the user tables (one transaction: all or nothing) and then the
/// backed-up prefs. Prefs the backup doesn't have are cleared, so the result
/// matches the backup rather than a mix of both phones.
Future<void> restoreBackup(
    BackupData d, Database db, SharedPreferences p) async {
  await db.transaction((txn) async {
    final b = txn.batch();
    for (final t in backupTables) {
      b.delete(t);
      for (final row in d.tables[t]!) {
        b.insert(t, row);
      }
    }
    await b.commit(noResult: true);
  });
  for (final k in p.getKeys().toList()) {
    if (backupKeepsPref(k, p.get(k))) await p.remove(k);
  }
  for (final MapEntry(:key, :value) in d.prefs.entries) {
    await switch (value) {
      final bool v => p.setBool(key, v),
      final int v => p.setInt(key, v),
      final double v => p.setDouble(key, v),
      final String v => p.setString(key, v),
      final List<String> v => p.setStringList(key, v),
      _ => Future.value(),
    };
  }
}
