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
}
