//
//  progress_merge.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Merges progress from two devices so nothing learned on either is lost.
//

import 'dart:convert';

/// Progress as plain JSON: {scores: {id: %}, steps: {id: step},
/// deck: {arabic: card json}, days: [day keys], last_lesson: id}.
typedef ProgressJson = Map<String, dynamic>;

/// Best score and furthest step win, days are joined, and for a word the
/// card answered last wins, so a forgotten word stays in box 1. Cards without
/// an answer time: the higher box wins (same box: the later due date). The
/// last lesson comes from [a] (this device) when it has one.
ProgressJson mergeProgress(ProgressJson a, ProgressJson b) {
  Map<String, dynamic> map(ProgressJson p, String key) =>
      Map<String, dynamic>.from(p[key] as Map? ?? const {});

  Map<String, int> maxOf(String key) {
    final result = map(a, key).map((k, v) => MapEntry(k, v as int));
    map(b, key).forEach((k, v) {
      if ((v as int) > (result[k] ?? -1)) result[k] = v;
    });
    return result;
  }

  final deck = map(a, 'deck');
  map(b, 'deck').forEach((word, card) {
    final mine = deck[word] as Map?;
    if (mine == null || _newer(card as Map, mine)) deck[word] = card;
  });

  return {
    'scores': maxOf('scores'),
    'steps': maxOf('steps'),
    'deck': deck,
    'days': ({
      ...?(a['days'] as List?)?.cast<int>(),
      ...?(b['days'] as List?)?.cast<int>(),
    }.toList()..sort()),
    'last_lesson': a['last_lesson'] ?? b['last_lesson'],
  };
}

bool _newer(Map card, Map than) {
  final at = card['answeredAt'] as int? ?? 0;
  final otherAt = than['answeredAt'] as int? ?? 0;
  if (at != otherAt) return at > otherAt;
  final box = card['box'] as int, otherBox = than['box'] as int;
  return box != otherBox
      ? box > otherBox
      : (card['due'] as int) > (than['due'] as int);
}

/// Same progress, whatever the key order (to skip needless writes).
bool sameProgress(ProgressJson a, ProgressJson b) =>
    _canonical(a) == _canonical(b);

String _canonical(Object? v) => switch (v) {
  final Map m =>
    '{${(m.entries.toList()..sort((x, y) => '${x.key}'.compareTo('${y.key}'))).map((e) => '${jsonEncode('${e.key}')}:${_canonical(e.value)}').join(',')}}',
  final List l => '[${l.map(_canonical).join(',')}]',
  _ => jsonEncode(v),
};
