//
//  progress_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Pass mark, stars and the flashcard box schedule.
//

import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('stars and pass mark', () {
    expect([null, 79, 80, 89, 90, 99, 100].map(Progress.stars), [
      0,
      0,
      1,
      1,
      2,
      2,
      3,
    ]);
    expect(Progress.passed(79), isFalse);
    expect(Progress.passed(80), isTrue);
  });

  test('knew it moves up a box, again resets to box 1 due now', () {
    final now = DateTime(2026, 12, 16, 15, 30);
    final card = WordCard(
      arabic: 'بَيْتٌ',
      meaning: 'a house',
      lessonId: 1,
      due: now,
    );

    final up = card.answered(knewIt: true, now: now);
    expect(up.box, 2);
    expect(up.due, DateTime(2026, 12, 18)); // box 2 = 2 days, from midnight
    expect(up.isDue(DateTime(2026, 12, 17, 23)), isFalse);

    final top = WordCard(
      arabic: 'x',
      meaning: 'x',
      lessonId: 1,
      box: 5,
      due: now,
    ).answered(knewIt: true, now: now);
    expect(top.box, 5);
    expect(top.due, DateTime(2026, 12, 30));

    final again = up.answered(knewIt: false, now: now);
    expect(again.box, 1);
    expect(again.isDue(now), isTrue);

    final json = WordCard.fromJson(up.toJson());
    expect((json.box, json.due, json.arabic), (up.box, up.due, up.arabic));
  });

  test('streak counts days in a row, ending today or yesterday', () {
    final now = DateTime(2026, 3, 2, 9);
    const key = Progress.dayKey;
    expect(Progress.streak([], now), 0);
    // Across a month end: Feb 28, Mar 1, Mar 2.
    expect(
      Progress.streak([
        key(DateTime(2026, 2, 28)),
        key(DateTime(2026, 3, 1)),
        key(now),
      ], now),
      3,
    );
    // Nothing today yet: yesterday's streak still counts.
    expect(
      Progress.streak([
        key(DateTime(2026, 2, 28)),
        key(DateTime(2026, 3, 1)),
      ], now),
      2,
    );
    // A gap ends it.
    expect(Progress.streak([key(DateTime(2026, 2, 27)), key(now)], now), 1);
  });
}
