import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/tafsir/tafsir_source.dart';

/// Approved meaning translations (quran.com resource ids) shown under the
/// Arabic text when the UI isn't Arabic. The Arabic text itself never changes.
const _translations = {
  'en': (20, 'Saheeh International'),
  'id': (33, 'Kementerian Agama RI'),
  'ms': (39, 'Abdullah Muhammad Basmeih'),
  'ur': (54, 'Maulana Muhammad Junagarhi'),
  'tr': (77, 'Diyanet İşleri'),
  'fr': (31, 'Muhammad Hamidullah'),
  'bn': (213, 'Dr. Abu Bakr Muhammad Zakaria'),
};

/// quran.com has no Malay or French word-by-word set; Indonesian reads
/// naturally to Malay speakers, and French falls back to the bundled English.
const _wordLanguage = {'id': 'id', 'ms': 'id', 'ur': 'ur', 'tr': 'tr', 'bn': 'bn'};

class TranslationRepo {
  static final _mem = <String, List<String>>{};

  static String get _lang => AppSettings.instance.locale.languageCode;

  /// Translator name for the current UI language, null in Arabic UI.
  static String? get name => _translations[_lang]?.$2;

  /// One string per ayah of [sura] in the UI language; null in Arabic UI.
  /// Cached on disk after the first fetch; throws when offline and uncached.
  static Future<List<String>?> sura(int sura) async {
    final id = _translations[_lang]?.$1;
    if (id == null) return null;
    return _cached('t${id}_$sura', () async {
      final body = await _get(
          'https://api.quran.com/api/v4/quran/translations/$id?chapter_number=$sura');
      return [for (final t in body['translations']) _clean(t['text'])];
    });
  }

  /// Word-by-word meanings of one ayah in order, for languages that have a
  /// set on quran.com; null means use the bundled Arabic/English data.
  static Future<List<String>?> words(int sura, int aya) async {
    final lang = _wordLanguage[_lang];
    if (lang == null) return null;
    return _cached('w${lang}_${sura}_$aya', () async {
      final body = await _get(
          'https://api.quran.com/api/v4/verses/by_key/$sura:$aya?words=true&language=$lang');
      return [
        for (final w in body['verse']['words'])
          if (w['char_type_name'] == 'word') '${w['translation']['text']}'
      ];
    });
  }

  static Future<List<String>> _cached(
      String key, Future<List<String>> Function() fetch) async {
    if (_mem[key] case final hit?) return hit;
    final f = File(
        '${(await getApplicationSupportDirectory()).path}/translations/$key.json');
    final List<String> list;
    if (await f.exists()) {
      list = List<String>.from(jsonDecode(await f.readAsString()));
    } else {
      list = await fetch();
      await f.create(recursive: true);
      await f.writeAsString(jsonEncode(list));
    }
    return _mem[key] = list;
  }

  static Future<dynamic> _get(String url) async {
    final res =
        await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) throw HttpException('${res.statusCode}');
    return jsonDecode(res.body);
  }

  // footnote markers like <sup foot_note=123>1</sup> carry no text of their own
  static String _clean(String s) =>
      htmlToText(s.replaceAll(RegExp(r'<sup[^>]*>.*?</sup>'), ''));
}
