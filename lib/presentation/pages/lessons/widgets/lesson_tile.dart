import 'package:arabic_learn/common/extensions/mediaquery_extensions.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../../../widgets/arabic_text.dart';

/// One lesson: number, topic, stars, Arabic title; a lock until the previous
/// lesson is passed.
class LessonTile extends StatelessWidget {
  final LessonModel lesson;
  final bool isOpen;

  /// Best quiz percent; null when the quiz was never taken.
  final int? score;
  final VoidCallback onTap;

  const LessonTile({
    super.key,
    required this.lesson,
    required this.isOpen,
    required this.score,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final passed = Progress.passed(score);
    final stars = Progress.stars(score);
    // Large text leaves no room side by side: the Arabic goes under the topic.
    final stacked = context.isLargeText;
    final arabic = DefaultTextStyle.merge(
      maxLines: 4,
      child: ArabicText(lesson.title, size: 22),
    );
    return Opacity(
      opacity: isOpen ? 1 : 0.45,
      child: CupertinoListTile(
        padding: const .symmetric(horizontal: 20, vertical: 10),
        leadingSize: 32,
        leading: Container(
          alignment: .center,
          decoration: BoxDecoration(
            shape: .circle,
            color: passed ? colors.success : colors.surfaceSelected,
          ),
          child: isOpen
              ? Text(
                  '${lesson.number}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: .w600,
                    color: passed ? colors.onSuccess : colors.textPrimary,
                  ),
                )
              : Icon(
                  CupertinoIcons.lock_fill,
                  size: 15,
                  color: colors.hint,
                  semanticLabel: Words.locked.str,
                ),
        ),
        title: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              lesson.topicIn(context.locale.languageCode),
              maxLines: 4,
              style: context.textStyles.headline,
            ),
            if (stacked) arabic,
          ],
        ),
        subtitle: Wrap(
          crossAxisAlignment: .center,
          children: [
            Text(Words.lessonNumber.tr(args: ['${lesson.number}'])),
            if (score != null) ...[
              const SizedBox(width: 6),
              for (var i = 0; i < 3; i++)
                Icon(
                  i < stars ? CupertinoIcons.star_fill : CupertinoIcons.star,
                  size: 13,
                  color: i < stars
                      ? CupertinoColors.systemYellow
                      : colors.disabled,
                  // Once for the three stars.
                  semanticLabel: i == 0
                      ? Words.bestScore.tr(args: ['$score'])
                      : null,
                ),
            ],
          ],
        ),
        additionalInfo: stacked
            ? null
            : ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * 0.35,
                ),
                child: arabic,
              ),
        trailing: const CupertinoListTileChevron(),
        onTap: isOpen ? onTap : () => _showLocked(context),
      ),
    );
  }

  void _showLocked(BuildContext context) => showCupertinoDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (context) => CupertinoAlertDialog(
      title: const Icon(CupertinoIcons.lock_fill),
      content: Text(Words.locked.str),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
