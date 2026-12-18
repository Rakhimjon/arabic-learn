//
//  progress.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Lesson pass mark and stars, shared by the lessons list and the quiz.
//

/// A lesson opens only after the previous one is passed.
abstract final class Progress {
  static const passPercent = 80;

  static bool passed(int? percent) => (percent ?? 0) >= passPercent;

  /// 0 below the pass mark, then 1, 2 or 3.
  static int stars(int? percent) => switch (percent ?? 0) {
    100 => 3,
    >= 90 => 2,
    >= passPercent => 1,
    _ => 0,
  };

  /// Day key for the streak: 2026-12-18 -> 20261218.
  static int dayKey(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  /// Days in a row with practice, ending today, or yesterday when today has
  /// none yet (the streak is not lost before the day ends).
  static int streak(Iterable<int> days, DateTime now) {
    final set = days.toSet();
    var day = DateTime(now.year, now.month, now.day);
    if (!set.contains(dayKey(day))) day = day.subtract(const Duration(days: 1));
    var count = 0;
    while (set.contains(dayKey(day))) {
      count++;
      day = DateTime(day.year, day.month, day.day - 1);
    }
    return count;
  }
}
