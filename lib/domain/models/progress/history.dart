//
//  history.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  What the learner did on each day, read from the daily logs.
//

import 'progress.dart';

/// The names are saved in the logs: do not rename them.
enum HistoryKind {
  quiz,
  listening,
  notebook,
  typing,
  review,
  speak,
  tutor;

  /// Key in a day's log: "quiz_3" for a lesson, "review" without one.
  String key([int? lessonId]) => lessonId == null ? name : '${name}_$lessonId';

  /// These save the best percent of the day, the others count.
  bool get isPercent => this == quiz || this == listening;
}

typedef HistoryItem = ({HistoryKind kind, int? lessonId, int value});

/// No items: a day practised before the logs existed.
typedef HistoryDay = ({DateTime day, List<HistoryItem> items});

/// Newest day first. [days] are Progress.dayKey numbers; [logs] maps the same
/// numbers, as text, to {"quiz_3": 90, "review": 12}.
List<HistoryDay> historyOf(Iterable<int> days, Map<String, Map> logs) => [
  for (final key in {
    ...days,
    ...logs.keys.map(int.parse),
  }.toList()..sort((a, b) => b - a))
    (
      day: DateTime(key ~/ 10000, key ~/ 100 % 100, key % 100),
      items: _itemsOf(logs['$key'] ?? const {}),
    ),
];

/// Whether [item] of day number [day] in [days] is below the pass mark and
/// still the newest result there: a later try replaces it.
bool needsRepeat(List<HistoryDay> days, int day, HistoryItem item) =>
    item.kind.isPercent &&
    !Progress.passed(item.value) &&
    !days
        .take(day)
        .expand((d) => d.items)
        .any((i) => i.kind == item.kind && i.lessonId == item.lessonId);

List<HistoryItem> _itemsOf(Map log) => [
  for (final kind in HistoryKind.values)
    for (final e in log.entries)
      if ('${e.key}'.split('_') case [
        final name,
        ...final id,
      ] when name == kind.name)
        (
          kind: kind,
          lessonId: id.isEmpty ? null : int.parse(id.single),
          value: e.value as int,
        ),
];
