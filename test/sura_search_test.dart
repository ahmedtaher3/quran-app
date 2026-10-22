import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/recite/recite_view.dart';

void main() {
  test('sura search', () {
    const yasin = 'سُورَةُ يسٓ';
    expect(suraMatches(yasin, 36, ''), isTrue); // empty shows all
    expect(suraMatches(yasin, 36, 'يس'), isTrue);
    expect(suraMatches(yasin, 36, 'سورة يس'), isTrue);
    expect(suraMatches(yasin, 36, '36'), isTrue);
    expect(suraMatches(yasin, 36, '٣٦'), isTrue);
    expect(suraMatches(yasin, 36, '3'), isFalse); // exact number only
    expect(suraMatches('سُورَةُ البَقَرَةِ', 2, 'البقره'), isTrue);
    expect(suraMatches('سُورَةُ البَقَرَةِ', 2, 'xyz'), isFalse);
  });
}
