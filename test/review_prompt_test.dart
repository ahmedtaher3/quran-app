import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/core/review_prompt.dart';

void main() {
  test('rating prompt: a week of use, a finished sura, once', () {
    final first = DateTime(2026, 12, 1, 10);
    bool ask(DateTime now,
            {DateTime? firstLaunch, bool asked = false, bool finished = true}) =>
        shouldAskForReview(
            now: now,
            firstLaunch: firstLaunch ?? first,
            alreadyAsked: asked,
            finishedSura: finished);

    expect(ask(DateTime(2026, 12, 8, 9)), isFalse); // 6 days 23 hours
    expect(ask(DateTime(2026, 12, 8, 10)), isTrue); // exactly 7 days
    expect(ask(DateTime(2027, 1, 1)), isTrue);
    expect(ask(DateTime(2027, 1, 1), asked: true), isFalse);
    expect(ask(DateTime(2027, 1, 1), finished: false), isFalse);
    expect(
        shouldAskForReview(
            now: DateTime(2027),
            firstLaunch: null,
            alreadyAsked: false,
            finishedSura: true),
        isFalse);
  });
}
