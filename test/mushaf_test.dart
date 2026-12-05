import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/core/app_theme.dart';
import 'package:untitled/features/Koran/data/mushaf_pages.dart';

/// Words on [lines] (line -> [sura, first aya, words]) as the cache holds them.
List<List<Object>> page(Map<int, List<int>> lines) => [
      for (final e in lines.entries)
        for (var i = 0; i < e.value[2]; i++)
          [e.key, e.value[0], e.value[1], 'g', i + 1],
    ];

String kinds(List<MushafLine> lines) => lines
    .map((l) => switch (l.kind) {
          LineKind.header => 'H${l.sura}',
          LineKind.basmala => 'B${l.sura}',
          LineKind.text => 't',
        })
    .join(' ');

void main() {
  test('reading mode: saved value wins, old flow switch migrates', () {
    expect(readingModeFrom(null, null), ReadingMode.cards);
    expect(readingModeFrom(null, false), ReadingMode.cards);
    expect(readingModeFrom(null, true), ReadingMode.flow);
    expect(readingModeFrom('mushaf', true), ReadingMode.mushaf);
    expect(readingModeFrom('cards', true), ReadingMode.cards);
    expect(readingModeFrom('bogus', true), ReadingMode.flow);
  });

  test('verse key', () {
    expect(parseVerseKey('2:255'), (sura: 2, aya: 255));
    expect(parseVerseKey('114:6'), (sura: 114, aya: 6));
  });

  test('API words: this page only, compact', () {
    // shape of api.qurancdn.com/api/qdc/verses/by_page/{n}
    final json = {
      'verses': [
        {
          'verse_key': '5:77',
          'words': [
            {
              'verse_key': '5:77',
              'line_number': 14,
              'page_number': 120,
              'code_v2': 'ﱁ',
              'position': 12,
              'char_type_name': 'word'
            },
            {
              'verse_key': '5:77',
              'line_number': 1,
              'page_number': 121,
              'code_v2': 'ﱂ',
              'position': 13,
              'char_type_name': 'end'
            },
          ]
        }
      ]
    };
    expect(wordsFromApi(json, 120), [
      [14, 5, 77, 'ﱁ', 12]
    ]);
    expect(wordsFromApi(json, 121), [
      [1, 5, 77, 'ﱂ', 0]
    ]);
  });

  test('page 604: three suras, each with header and basmala', () {
    final lines = layoutLines(page({
      3: [112, 1, 13],
      4: [112, 4, 6],
      7: [113, 1, 12],
      8: [113, 3, 10],
      9: [113, 5, 6],
      12: [114, 1, 9],
      13: [114, 3, 8],
      14: [114, 5, 5],
      15: [114, 6, 4],
    }));
    expect(kinds(lines), 'H112 B112 t t H113 B113 t t t H114 B114 t t t t');
    expect(lines[2].words.first, (sura: 112, aya: 1, code: 'g', pos: 1));
  });

  test('header at the foot of the page, basmala atop the next', () {
    final p76 = layoutLines(page({
      for (var n = 1; n <= 14; n++) n: [3, 195, 8]
    }));
    expect(kinds(p76), '${List.filled(14, 't').join(' ')} H4');
    final p77 = layoutLines(page({
      for (var n = 2; n <= 15; n++) n: [4, 1, 8]
    }));
    expect(kinds(p77), 'B4 ${List.filled(14, 't').join(' ')}');
  });

  test('at-Tawba has no basmala; al-Fatiha has its own as ayah 1', () {
    final p187 = layoutLines(page({
      for (var n = 2; n <= 15; n++) n: [9, 1, 9]
    }));
    expect(kinds(p187).split(' ').take(2).join(' '), 'H9 t');
    expect(p187.length, 15);

    // pages 1-2 sit low on the API's lines; extra empty lines are dropped
    final p1 = layoutLines(page({
      for (var n = 9; n <= 15; n++) n: [1, 1, 5]
    }));
    expect(kinds(p1), 'H1 t t t t t t t');
    final p2 = layoutLines(page({
      for (var n = 10; n <= 15; n++) n: [2, 1, 7]
    }));
    expect(kinds(p2), 'H2 B2 t t t t t t');
  });

  test('the last sura has no next header', () {
    final lines = layoutLines(page({
      1: [114, 6, 4]
    }));
    expect(kinds(lines), 't');
  });

  test('a page cached before word positions still lays out', () {
    final lines = layoutLines([
      [1, 2, 5, 'a'],
      [1, 2, 5, 'b'],
    ]);
    expect(lines.first.words.map((w) => w.pos), [-1, -1]);
  });
}
