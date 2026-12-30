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
/// deck: {arabic: card json}, days: [day keys],
/// history: {day key: {what: number}}, last_lesson: id,
/// reset_at: time of the account's last reset, 0 = never}.
typedef ProgressJson = Map<String, dynamic>;

/// Best score and furthest step win, days are joined, and for a word the
/// card answered last wins, so a forgotten word stays in box 1. Cards without
/// an answer time: the higher box wins (same box: the later due date). In the
/// history the higher number wins: adding both would count again on each sync.
/// The last lesson comes from [a] (this device) when it has one.
///
/// A side that has not seen the other's reset is dropped whole. A side without
/// a reset time is merged: this device was never synced with the account, or
/// an older app version saved the account's copy.
ProgressJson mergeProgress(ProgressJson a, ProgressJson b) {
  final resetA = a['reset_at'] as int?, resetB = b['reset_at'] as int?;
  if (resetA != null && resetB != null && resetA != resetB) {
    return resetA > resetB ? a : b;
  }

  Map<String, dynamic> map(ProgressJson p, String key) =>
      Map<String, dynamic>.from(p[key] as Map? ?? const {});

  Map<String, int> maxOf(Map<String, dynamic> a, Map<String, dynamic> b) {
    final result = a.map((k, v) => MapEntry(k, v as int));
    b.forEach((k, v) {
      if ((v as int) > (result[k] ?? -1)) result[k] = v;
    });
    return result;
  }

  final history = map(a, 'history'), otherHistory = map(b, 'history');

  final deck = map(a, 'deck');
  map(b, 'deck').forEach((word, card) {
    final mine = deck[word] as Map?;
    if (mine == null || _newer(card as Map, mine)) deck[word] = card;
  });

  return {
    'scores': maxOf(map(a, 'scores'), map(b, 'scores')),
    'steps': maxOf(map(a, 'steps'), map(b, 'steps')),
    'deck': deck,
    'days': ({
      ...?(a['days'] as List?)?.cast<int>(),
      ...?(b['days'] as List?)?.cast<int>(),
    }.toList()..sort()),
    'history': {
      for (final day in {...history.keys, ...otherHistory.keys})
        day: maxOf(map(history, day), map(otherHistory, day)),
    },
    'last_lesson': a['last_lesson'] ?? b['last_lesson'],
    'reset_at': resetA ?? resetB ?? 0,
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

/// Whether [merged] has something that the saved [remote] progress lacks.
/// Two differences alone are not sent, or two open devices would overwrite
/// each other without end; they go with the next thing learned here:
/// another last lesson, because each device keeps its own, and the keys that
/// an older app version leaves out when it saves.
bool shouldSendBack(ProgressJson merged, ProgressJson remote) => !sameProgress({
  for (final e in merged.entries)
    if (remote.containsKey(e.key) ||
        !const {'history', 'reset_at'}.contains(e.key))
      e.key: e.key == 'last_lesson' ? remote[e.key] ?? e.value : e.value,
}, remote);

String _canonical(Object? v) => switch (v) {
  final Map m =>
    '{${(m.entries.toList()..sort((x, y) => '${x.key}'.compareTo('${y.key}'))).map((e) => '${jsonEncode('${e.key}')}:${_canonical(e.value)}').join(',')}}',
  final List l => '[${l.map(_canonical).join(',')}]',
  _ => jsonEncode(v),
};
