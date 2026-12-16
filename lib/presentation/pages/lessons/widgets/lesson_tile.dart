import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../widgets/arabic_text.dart';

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
    final stars = Progress.stars(score);
    return Opacity(
      opacity: isOpen ? 1 : 0.5,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Progress.passed(score)
              ? context.appColors.success
              : null,
          foregroundColor: Progress.passed(score)
              ? context.appColors.onSuccess
              : null,
          child: isOpen
              ? Text('${lesson.number}')
              : const Icon(CupertinoIcons.lock_fill, size: 18),
        ),
        title: Text(lesson.topic),
        subtitle: Row(
          children: [
            Text(Words.lessonNumber.tr(args: ['${lesson.number}'])),
            const SizedBox(width: 8),
            if (score != null)
              for (var i = 0; i < 3; i++)
                Icon(
                  i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 16,
                  color: i < stars ? Colors.amber : context.appColors.disabled,
                ),
          ],
        ),
        trailing: ArabicText(lesson.title, size: 20),
        onTap: isOpen
            ? onTap
            : () => ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(Words.locked.str))),
      ),
    );
  }
}
