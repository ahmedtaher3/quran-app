import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/l10n/l10n.dart';
import 'package:untitled/features/Koran/data/data_sources/local/db_helper.dart';

class TafsirSource {
  final int id; // quran.com resource id; 0 = bundled Muyassar
  final String _ar, _latin;
  final bool arabic; // language of the tafsir text itself
  const TafsirSource(this.id, this._ar, this._latin, {this.arabic = true});
  String get name => AppSettings.instance.isArabic ? _ar : _latin;
}

const _arabicSources = [
  TafsirSource(0, "الميسر", "Al-Muyassar"),
  TafsirSource(91, "السعدي", "As-Sa'di"),
  TafsirSource(14, "ابن كثير", "Ibn Kathir"),
  TafsirSource(15, "الطبري", "At-Tabari"),
  TafsirSource(90, "القرطبي", "Al-Qurtubi"),
  TafsirSource(94, "البغوي", "Al-Baghawi"),
  TafsirSource(93, "الوسيط", "Al-Wasit"),
];
const _englishSources = [
  TafsirSource(169, "ابن كثير (إنجليزي)", "Ibn Kathir (English)", arabic: false),
  TafsirSource(168, "معارف القرآن (إنجليزي)", "Ma'arif al-Qur'an (English)",
      arabic: false),
];

/// Arabic UI lists the Arabic tafsirs first; other languages lead with the
/// English ones (quran.com has no Indonesian or Malay tafsir).
List<TafsirSource> get tafsirSources => AppSettings.instance.isArabic
    ? [..._arabicSources, ..._englishSources]
    : [..._englishSources, ..._arabicSources];

class TafsirRepo {
  static const _prefKey = 'tafsir_source';

  static Future<int> preferred() async =>
      (await SharedPreferences.getInstance()).getInt(_prefKey) ??
      tafsirSources.first.id;

  static Future<void> setPreferred(int id) async =>
      (await SharedPreferences.getInstance()).setInt(_prefKey, id);

  /// Whole-tafsir download in progress: which source, and 0..1.
  static final download = ValueNotifier<({int source, double value})?>(null);
  static bool _cancel = false;
  static const _ayahCount = 6236;

  static Future<int> _cached(int source, [int? sura]) async {
    final db = await DBHelper.database;
    return Sqflite.firstIntValue(await db.rawQuery(
            'SELECT COUNT(*) FROM tafsir_cache WHERE source = ?'
            '${sura == null ? '' : ' AND sura = ?'}',
            [source, if (sura != null) sura])) ??
        0;
  }

  /// Every ayah of [source] is on the device (0, the bundled one, always).
  static Future<bool> isComplete(int source) async =>
      source == 0 || await _cached(source) >= _ayahCount;

  static void cancelDownload() => _cancel = true;

  /// Fetches [source] a sura at a time (one request each) into the same
  /// cache single ayahs use; suras already complete are skipped, so a
  /// cancelled or failed download resumes. Throws on network failure.
  static Future<void> downloadAll(int source) async {
    if (download.value != null) return;
    _cancel = false;
    download.value = (source: source, value: 0);
    final db = await DBHelper.database;
    final suras = await DBHelper.getSuras();
    try {
      for (final s in suras) {
        if (_cancel) return;
        if (await _cached(source, s.number) < s.ayahs) {
          final body = await _getJson(
              'https://api.quran.com/api/v4/tafsirs/$source/by_chapter/${s.number}?per_page=300');
          final batch = db.batch();
          String? groupStart; // grouped tafsirs: text on the group's first ayah
          for (final t in body['tafsirs'] as List) {
            final key = t['verse_key'] as String;
            var text = htmlToText(t['text'] ?? '');
            if (text.isEmpty) {
              if (groupStart == null) continue; // fetched one by one later
              text = l10n.tafsirGrouped(groupStart);
            } else {
              groupStart = key;
            }
            batch.insert(
                'tafsir_cache',
                {
                  'source': source,
                  'sura': s.number,
                  'aya': int.parse(key.split(':').last),
                  'text': text
                },
                conflictAlgorithm: ConflictAlgorithm.replace);
          }
          await batch.commit(noResult: true);
        }
        download.value = (source: source, value: s.number / suras.length);
      }
    } finally {
      download.value = null;
    }
  }

  static Future<Map<String, dynamic>> _getJson(String url) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final res = await (await client.getUrl(Uri.parse(url))).close();
      if (res.statusCode != 200) throw HttpException('${res.statusCode}');
      return jsonDecode(await res.transform(utf8.decoder).join());
    } finally {
      client.close();
    }
  }

  /// Cached forever after first fetch; throws on network failure.
  static Future<String> get(int sourceId, int sura, int aya) async {
    final db = await DBHelper.database;
    final hit = await db.query('tafsir_cache',
        where: 'source = ? AND sura = ? AND aya = ?',
        whereArgs: [sourceId, sura, aya]);
    if (hit.isNotEmpty) return hit.first['text'] as String;

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await client.getUrl(Uri.parse(
          'https://api.quran.com/api/v4/tafsirs/$sourceId/by_ayah/$sura:$aya'));
      final res = await req.close();
      if (res.statusCode != 200) throw HttpException('${res.statusCode}');
      final body = jsonDecode(await res.transform(utf8.decoder).join());
      final t = body['tafsir'];
      var text = htmlToText(t['text'] ?? '');
      if (text.isEmpty) {
        // grouped tafsirs put the whole passage on the group's first ayah
        final keys = (t['verses'] as Map).keys.join(AppSettings.instance.isArabic ? '، ' : ', ');
        text = l10n.tafsirGrouped(keys);
      }
      await db.insert('tafsir_cache',
          {'source': sourceId, 'sura': sura, 'aya': aya, 'text': text});
      return text;
    } finally {
      client.close();
    }
  }
}

String htmlToText(String html) => html
    .replaceAll(RegExp(r'<br\s*/?>|</p>|</h\d>', caseSensitive: false), '\n')
    .replaceAll(RegExp(r'<[^>]+>'), '')
    .replaceAll('&nbsp;', ' ')
    .replaceAll('&quot;', '"')
    .replaceAll('&#39;', "'")
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&amp;', '&')
    .replaceAll(RegExp(r'\n{3,}'), '\n\n')
    .trim();
