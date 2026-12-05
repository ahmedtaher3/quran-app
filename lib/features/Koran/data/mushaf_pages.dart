import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// The printed Madinah mushaf (King Fahd complex, 1421H print), page by page:
/// QCF V2 glyph codes per word with their line on the page, from the API
/// quran.com itself uses, drawn with that page's own font. Both are
/// downloaded once and kept on disk.

const mushafPageCount = 604;

/// All 604 fonts (198 MB, 160-860 KB a page) and line data (~2 MB),
/// measured Dec 2026; shown before the whole-mushaf download.
const mushafFullBytes = 210 * 1000 * 1000;

/// `mushaf=1` is the QCF V2 layout. The plain v4 /verses/by_page puts some
/// words on the wrong page/line (e.g. 5:77, 6:131), this one doesn't.
String mushafPageUrl(int page) =>
    'https://api.qurancdn.com/api/qdc/verses/by_page/$page'
    '?words=true&per_page=all&mushaf=1'
    '&word_fields=verse_key,page_number,line_number,code_v2,position';

/// TTF, not the smaller woff2 the website loads: Flutter's FontLoader only
/// reads TrueType/OpenType.
String mushafFontUrl(int page) =>
    'https://verses.quran.foundation/fonts/quran/hafs/v2/ttf/p$page.ttf';

/// "2:255" -> (sura: 2, aya: 255).
({int sura, int aya}) parseVerseKey(String key) {
  final i = key.indexOf(':');
  return (
    sura: int.parse(key.substring(0, i)),
    aya: int.parse(key.substring(i + 1))
  );
}

/// [pos] is the word's place in its ayah, 1-based, as the recitation
/// timing counts it: 0 for the ayah-end rosette, -1 when unknown (a page
/// cached before positions were kept).
typedef MushafWord = ({int sura, int aya, String code, int pos});

enum LineKind { text, header, basmala }

class MushafLine {
  final LineKind kind;
  final int sura; // the sura a header / basmala opens
  final List<MushafWord> words;
  const MushafLine.text(this.words)
      : kind = LineKind.text,
        sura = 0;
  const MushafLine(this.kind, this.sura) : words = const [];
}

/// This page's words from an API response, compact for the disk cache:
/// `[line, sura, aya, glyph, position]`, in reading order. Ayah-end markers
/// are words too (their glyph is the numbered rosette), at position 0.
/// Positions come from the API: an ayah carried over from the page before
/// goes on counting from there.
List<List<Object>> wordsFromApi(Map<String, dynamic> json, int page) {
  final out = <List<Object>>[];
  for (final v in json['verses'] as List) {
    for (final w in v['words'] as List) {
      if (w['page_number'] != page) continue;
      final k = parseVerseKey(w['verse_key'] ?? v['verse_key']);
      final end = w['char_type_name'] == 'end';
      out.add([
        w['line_number'] as int,
        k.sura,
        k.aya,
        w['code_v2'] as String,
        end ? 0 : (w['position'] as int? ?? -1),
      ]);
    }
  }
  return out;
}

/// The page's lines top to bottom, with sura headers and basmalas where the
/// print has them. The API only numbers lines that hold words; the empty
/// ones are these:
/// - before an ayah 1: its basmala on the last empty line (not for
///   al-Fatiha, where it is the ayah, nor at-Tawba), and the header above
///   it. A single empty line at the top is the basmala alone when the
///   header closed the page before.
/// - after the last word: the next sura's header.
/// Pages 1-2 have more empty lines than that; they are dropped and the page
/// is centered, as printed. Checked against all 604 pages.
List<MushafLine> layoutLines(List<List<Object>> words) {
  final byLine = <int, List<MushafWord>>{};
  for (final w in words) {
    (byLine[w[0] as int] ??= []).add((
      sura: w[1] as int,
      aya: w[2] as int,
      code: w[3] as String,
      pos: w.length > 4 ? w[4] as int : -1,
    ));
  }
  final out = <MushafLine>[];
  var empty = 0;
  for (var n = 1; n <= 15; n++) {
    final line = byLine[n];
    if (line == null) {
      empty++;
      continue;
    }
    final first = line.first;
    if (empty > 0 && first.aya == 1) {
      final s = first.sura;
      final basmala = s != 1 && s != 9;
      if (!basmala || empty >= 2) out.add(MushafLine(LineKind.header, s));
      if (basmala) out.add(MushafLine(LineKind.basmala, s));
    }
    empty = 0;
    out.add(MushafLine.text(line));
  }
  final last = out.lastOrNull?.words.lastOrNull;
  if (empty > 0 && last != null && last.sura < 114) {
    out.add(MushafLine(LineKind.header, last.sura + 1));
  }
  return out;
}

/// Downloads, disk cache (`<app support>/mushaf/p{n}.json` + `p{n}.ttf`) and
/// runtime fonts for the mushaf pages.
class MushafStore {
  MushafStore._();
  static final instance = MushafStore._();

  static String fontFamily(int page) => 'QCF2_P$page';

  /// 0..1 while the whole mushaf downloads.
  final progress = ValueNotifier<double?>(null);
  bool _cancelled = false;

  // ponytail: a loaded font stays in the engine for the session (Flutter
  // can't unload one); reading the whole mushaf in one go holds ~200 MB.
  final _pages = <int, Future<List<MushafLine>>>{};

  Directory? _dir;
  Future<Directory> _directory() async => _dir ??=
      await Directory('${(await getApplicationSupportDirectory()).path}/mushaf')
          .create(recursive: true);

  /// The page's lines, its font registered as [fontFamily]. Throws when
  /// it isn't cached and can't be downloaded; the next call tries again.
  Future<List<MushafLine>> load(int page) => _pages[page] ??= _load(page);

  Future<List<MushafLine>> _load(int page) async {
    try {
      final (data, font) = await _fetch(page);
      final loader = FontLoader(fontFamily(page))
        ..addFont(font.readAsBytes().then(ByteData.sublistView));
      await loader.load();
      var words = (jsonDecode(await data.readAsString()) as List)
          .map((w) => (w as List).cast<Object>())
          .toList();
      // cached by 2.4.0, before word positions: fetch the page's data again
      // (the font stays), or keep it without word-by-word when offline
      if (words.isNotEmpty && words.first.length < 5) {
        try {
          // short: offline fails at once, a slow network shouldn't hold
          // up a page that is already on disk
          final body = await _get(mushafPageUrl(page),
              timeout: const Duration(seconds: 6));
          final fresh = wordsFromApi(jsonDecode(utf8.decode(body)), page);
          if (fresh.isNotEmpty) {
            await _write(data, utf8.encode(jsonEncode(fresh)));
            words = fresh;
          }
        } catch (_) {}
      }
      return layoutLines(words);
    } catch (_) {
      _pages.remove(page);
      rethrow;
    }
  }

  /// Both files of [page] on disk, downloading what's missing.
  Future<(File, File)> _fetch(int page) async {
    final dir = await _directory();
    final data = File('${dir.path}/p$page.json');
    final font = File('${dir.path}/p$page.ttf');
    if (!data.existsSync()) {
      final body = await _get(mushafPageUrl(page));
      final words = wordsFromApi(jsonDecode(utf8.decode(body)), page);
      if (words.isEmpty) throw const FormatException('empty page');
      await _write(data, utf8.encode(jsonEncode(words)));
    }
    if (!font.existsSync()) await _write(font, await _get(mushafFontUrl(page)));
    return (data, font);
  }

  Future<Uint8List> _get(String url,
      {Duration timeout = const Duration(seconds: 30)}) async {
    final res = await http.get(Uri.parse(url)).timeout(timeout);
    if (res.statusCode != 200) throw HttpException('${res.statusCode} $url');
    return res.bodyBytes;
  }

  // a .part first so a killed write never looks cached; unique, as the
  // reader and the whole-mushaf download may fetch the same page at once
  Future<void> _write(File f, List<int> bytes) async {
    final part =
        File('${f.path}.${DateTime.now().microsecondsSinceEpoch}.part');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(f.path);
  }

  Future<int> cachedPages() async {
    final dir = await _directory();
    return dir.listSync().where((f) => f.path.endsWith('.ttf')).length;
  }

  Future<int> totalBytes() async {
    final dir = await _directory();
    var n = 0;
    for (final f in dir.listSync()) {
      if (f is File) n += f.lengthSync();
    }
    return n;
  }

  Future<bool> isComplete() async => await cachedPages() >= mushafPageCount;

  /// Every page for offline reading, a few at a time. Throws on a network
  /// failure; what was fetched stays cached.
  Future<void> downloadAll() async {
    if (progress.value != null) return;
    _cancelled = false;
    progress.value = 0;
    var next = 1, done = 0;
    Future<void> worker() async {
      while (!_cancelled && next <= mushafPageCount) {
        try {
          await _fetch(next++);
        } catch (_) {
          _cancelled = true; // stop the other workers too
          rethrow;
        }
        progress.value = ++done / mushafPageCount;
      }
    }

    try {
      await Future.wait([for (var i = 0; i < 4; i++) worker()]);
    } finally {
      progress.value = null;
    }
  }

  void cancel() => _cancelled = true;

  /// Frees the space; pages download again as they are read.
  Future<void> deleteAll() async {
    final dir = await _directory();
    for (final f in dir.listSync()) {
      f.deleteSync();
    }
  }
}
