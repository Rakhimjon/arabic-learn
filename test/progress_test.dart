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
      box: 8,
      due: now,
    ).answered(knewIt: true, now: now);
    expect(top.box, 8);
    expect(top.due, DateTime(2027, 4, 15));

    final again = up.answered(knewIt: false, now: now);
    expect(again.box, 1);
    expect(again.isDue(now), isTrue);

    final json = WordCard.fromJson(up.toJson());
    expect(
      (json.box, json.due, json.arabic, json.answeredAt),
      (up.box, up.due, up.arabic, now),
    );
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

  test('new words are limited per day, known words are not', () {
    final now = DateTime(2026, 12, 24, 9);
    WordCard card(int i, {DateTime? answeredAt}) => WordCard(
      arabic: 'w${100 + i}',
      meaning: 'm',
      lessonId: 1,
      due: now,
      answeredAt: answeredAt,
    );
    final fresh = [for (var i = 0; i < 25; i++) card(i)];
    final seen = [
      for (var i = 50; i < 65; i++)
        card(i, answeredAt: now.subtract(const Duration(days: 3))),
    ];
    List<String> due(Iterable<WordCard> deck, int newToday) => [
      for (final c in dueToday(deck, now: now, newToday: newToday)) c.arabic,
    ];

    expect(due([...fresh, ...seen], 0).length, 10 + 15);
    expect(due([...fresh, ...seen], 10).length, 15);
    expect(due(fresh, 12), isEmpty);
    // The same words whatever order sync leaves the deck in.
    expect(due(fresh.reversed, 0), due(fresh, 0));

    // A new word answered "Again" is no longer new, and comes back last.
    final later = now.add(const Duration(minutes: 1));
    final again = fresh.first.answered(knewIt: false, now: later);
    final next = dueToday([again, ...fresh.skip(1)], now: later, newToday: 1);
    expect(next.length, 10);
    expect(next.last.arabic, again.arabic);

    // Box 2 asks for the Arabic, box 3 for the meaning again.
    final known = fresh.first.answered(knewIt: true, now: now);
    expect((fresh.first.meaningFirst, known.meaningFirst), (false, true));
    expect(known.answered(knewIt: true, now: now).meaningFirst, isFalse);
  });
}
