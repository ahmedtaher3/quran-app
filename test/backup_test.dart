import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';
import 'package:untitled/features/settings/backup.dart';

Future<Database> _db() async {
  final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath,
      options: OpenDatabaseOptions(singleInstance: false));
  await DBHelper.createUserTables(db);
  return db;
}

void main() {
  sqfliteFfiInit();

  test('prefs allowlist', () {
    expect(backupKeepsPref('theme', 'dark'), isTrue);
    expect(backupKeepsPref('last_ayah_2', 40), isTrue);
    expect(backupKeepsPref('prayer_alert_fajr_mode', 'adhan'), isTrue);
    expect(backupKeepsPref('prayer_last_reschedule', 1), isFalse);
    expect(backupKeepsPref('prayer_exact_mode', true), isFalse);
    expect(backupKeepsPref('update_config', '{}'), isFalse);
    expect(backupKeepsPref('adhan_catalog_cache', '{}'), isFalse);
    expect(backupKeepsPref('adhan_sound_all', '{"kind":"system"}'), isTrue);
    expect(
        backupKeepsPref('adhan_sound_all',
            '{"kind":"file","path":"/x.mp3","uri":"content://1"}'),
        isFalse);
    expect(backupKeepsPref('theme', null), isFalse);
  });

  test('round trip: export on one phone, restore on another', () async {
    SharedPreferences.setMockInitialValues({
      'theme': 'sepia',
      'quran_size': 30.0,
      'flow_reading': true,
      'global_last_sura': 18,
      'last_ayah_18': 2200,
      'khatma': '{"days":30,"start":0}',
      'prayer_alert_fajr_pre': 10,
      'prayer_last_reschedule': 123, // device-only, stays out
    });
    var p = await SharedPreferences.getInstance();
    final src = await _db();
    await src.insert('bookmarks',
        {'verse_id': 7, 'sura': 1, 'aya': 7, 'color': 1, 'note': 'n', 'created_at': 5});
    await src.insert('reading_log', {'day': '2026-12-01', 'verse_id': 1});
    await src.insert('reading_log', {'day': '2026-12-01', 'verse_id': 2});
    await src.insert('reading_log', {'day': '2026-12-02', 'verse_id': 3});
    await src.insert('hifz_cards',
        {'verse_id': 1, 'sura': 1, 'ease': 2.5, 'interval': 1, 'reps': 1, 'due': 9});
    await src.insert('tafsir_cache', {'source': 1, 'sura': 1, 'aya': 1, 'text': 't'});

    final json = (await collectBackup(src, p,
            appVersion: '2.3.0', now: DateTime(2026, 12, 5)))
        .toJson();
    expect(json, isNot(contains('prayer_last_reschedule')));
    expect(json, isNot(contains('tafsir_cache')));

    // the other phone already has its own data, which the backup replaces
    SharedPreferences.setMockInitialValues({
      'theme': 'dark',
      'last_ayah_2': 5,
      'prayer_exact_mode': true,
    });
    p = await SharedPreferences.getInstance();
    final dst = await _db();
    await dst.insert('bookmarks', {'verse_id': 99, 'sura': 2, 'aya': 1});

    final d = BackupData.parse(json);
    expect(d.createdAt, DateTime(2026, 12, 5));
    expect((d.bookmarks, d.hifzCards, d.readingDays), (1, 1, 2));
    await restoreBackup(d, dst, p);

    expect(p.getString('theme'), 'sepia');
    expect(p.getDouble('quran_size'), 30.0);
    expect(p.getBool('flow_reading'), isTrue);
    expect(p.getInt('last_ayah_18'), 2200);
    expect(p.getInt('prayer_alert_fajr_pre'), 10);
    expect(p.getInt('last_ayah_2'), isNull); // not in the backup
    expect(p.getBool('prayer_exact_mode'), isTrue); // device-only, kept
    expect(await dst.query('bookmarks'), await src.query('bookmarks'));
    expect(await dst.query('reading_log'), await src.query('reading_log'));
    expect(await dst.query('hifz_cards'), await src.query('hifz_cards'));
  });

  test('rejects files that are not our backup', () {
    expect(() => BackupData.parse('[]'), throwsFormatException);
    expect(() => BackupData.parse('{"app":"other","format":1}'),
        throwsFormatException);
    expect(
        () => BackupData.parse(
            '{"app":"path-to-quran","format":1,"createdAt":"2026-12-05","prefs":{},"tables":{"bookmarks":[1]}}'),
        throwsFormatException);
    expect(() => BackupData.parse('{"app":"path-to-quran","format":99}'),
        throwsA(isA<BackupTooNew>()));
    // unknown or device-only prefs in the file are ignored
    final d = BackupData.parse(
        '{"app":"path-to-quran","format":1,"createdAt":"2026-12-05","prefs":{"theme":"dark","update_config":"x"},"tables":{}}');
    expect(d.prefs, {'theme': 'dark'});
    expect(d.bookmarks, 0);
  });

  test('a bad row rolls the whole restore back', () async {
    SharedPreferences.setMockInitialValues({'theme': 'dark'});
    final p = await SharedPreferences.getInstance();
    final db = await _db();
    await db.insert('bookmarks', {'verse_id': 1, 'sura': 1, 'aya': 1});
    final d = BackupData.parse(
        '{"app":"path-to-quran","format":1,"createdAt":"2026-12-05","prefs":{"theme":"light"},'
        '"tables":{"bookmarks":[{"verse_id":2,"nope":1}]}}');
    await expectLater(restoreBackup(d, db, p), throwsA(anything));
    expect((await db.query('bookmarks')).single['verse_id'], 1);
    expect(p.getString('theme'), 'dark');
  });

  test('file name', () {
    expect(backupFileName(DateTime(2026, 12, 5)),
        'path-to-quran-backup-2026-12-05.json');
  });
}
