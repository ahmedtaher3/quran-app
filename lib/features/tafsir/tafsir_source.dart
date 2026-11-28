import 'dart:convert';
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';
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
