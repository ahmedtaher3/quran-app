import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/features/recite/recite_view.dart';

void main() {
  test('range and rounds pick the right ayat', () {
    final sura = [1, 2, 3, 4, 5];
    expect(const ReciteOptions().run(sura), sura);
    expect(const ReciteOptions(startAya: 2, endAya: 4).run(sura), [2, 3, 4]);
    expect(const ReciteOptions(startAya: 4, rounds: 2).run(sura), [4, 5, 4, 5]);
    // out-of-range input still gives at least one ayah
    expect(const ReciteOptions(startAya: 9, endAya: 2).run(sura), [5]);
    expect(const ReciteOptions(startAya: 1, endAya: 1, rounds: 3).run([7]),
        [7, 7, 7]);
  });
}
