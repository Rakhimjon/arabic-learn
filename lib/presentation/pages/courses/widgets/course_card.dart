import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/course_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes_path.dart';

/// Course card: coloured book badge, titles on their own lines, and progress.
class CourseCard extends StatelessWidget {
  final CourseModel course;
  final Color color;
  final int passed;
  final int total;

  const CourseCard({
    super.key,
    required this.course,
    required this.color,
    required this.passed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return CupertinoButton(
      padding: .zero,
      onPressed: () => context.go(RoutesPath.lessonsOf(course.id)),
      child: Container(
        padding: const .all(16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: .circular(18),
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: .circular(11),
                  ),
                  child: const Icon(
                    CupertinoIcons.book_fill,
                    color: CupertinoColors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(course.title, style: context.textStyles.headline),
                      Text(
                        Words.lessonsDone.tr(args: ['$passed', '$total']),
                        style: context.textStyles.secondary,
                      ),
                    ],
                  ),
                ),
                Icon(
                  CupertinoIcons.chevron_forward,
                  size: 18,
                  color: colors.disabled,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Directionality(
              textDirection: .rtl,
              child: Text(
                course.arabicTitle,
                style: context.textStyles.arabic(size: 24),
              ),
            ),
            Text(
              course.subtitleIn(context.locale.languageCode),
              style: context.textStyles.secondary,
            ),
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: .circular(3),
              child: SizedBox(
                height: 6,
                child: LayoutBuilder(
                  builder: (_, box) => Stack(
                    children: [
                      Container(color: colors.surfaceSelected),
                      Container(
                        width: total == 0 ? 0 : box.maxWidth * passed / total,
                        color: color,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
