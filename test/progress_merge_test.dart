//
//  progress_merge_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Merging progress from two devices.
//

import 'package:arabic_learn/domain/models/progress/progress_merge.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map card(int box, int due) => {'arabic': 'x', 'box': box, 'due': due};

  final phone = {
    'scores': {'1': 60, '2': 100},
    'steps': {'1': 3},
    'deck': {'بَيْتٌ': card(3, 10), 'بَابٌ': card(1, 50)},
    'days': [20261216, 20261218],
    'last_lesson': 2,
  };
  final web = {
    'scores': {'1': 90, '101': 80},
    'steps': {'1': 1, '101': 2},
    'deck': {'بَيْتٌ': card(2, 99), 'بَابٌ': card(1, 70), 'قَلَمٌ': card(1, 5)},
    'days': [20261217, 20261218],
    'last_lesson': 101,
  };

  test('nothing learned on either device is lost', () {
    final m = mergeProgress(phone, web);
    expect(m['scores'], {'1': 90, '2': 100, '101': 80});
    expect(m['steps'], {'1': 3, '101': 2});
    expect((m['deck'] as Map)['بَيْتٌ'], card(3, 10)); // higher box
    expect((m['deck'] as Map)['بَابٌ'], card(1, 70)); // same box, later due
    expect((m['deck'] as Map).length, 3);
    expect(m['days'], [20261216, 20261217, 20261218]);
    expect(m['last_lesson'], 2);
  });

  test('merge is stable, so syncing stops writing', () {
    final m = mergeProgress(phone, web);
    expect(sameProgress(mergeProgress(m, web), m), isTrue);
    expect(
      sameProgress(mergeProgress(web, m), m..['last_lesson'] = 101),
      isTrue,
    );
    expect(sameProgress({'a': 1, 'b': 2}, {'b': 2, 'a': 1}), isTrue);
    expect(sameProgress({'a': 1}, {'a': 2}), isFalse);
  });

  test('an empty remote document takes all local progress', () {
    expect(sameProgress(mergeProgress(phone, {}), {...phone}), isTrue);
  });
}
