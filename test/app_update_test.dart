import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/core/app_update.dart';

void main() {
  test('versions compare numerically', () {
    expect(compareVersions('2.10.0', '2.9.1'), 1);
    expect(compareVersions('2.0', '2.0.0'), 0);
    expect(compareVersions('2.0.0+5', '2.0.1'), -1);
  });

  test('prompt choice', () {
    UpdateState s(String cur, {String? skipped}) => updateStateFor(
        current: cur, latest: '2.1.0', min: '2.0.0', skipped: skipped);
    expect(s('1.9.9'), UpdateState.required);
    expect(s('2.0.0'), UpdateState.optional);
    expect(s('2.0.0', skipped: '2.1.0'), UpdateState.none);
    expect(s('2.1.0'), UpdateState.none);
  });
}
