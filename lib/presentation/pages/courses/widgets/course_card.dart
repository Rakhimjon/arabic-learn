import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/domain/models/content/course_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes_path.dart';
import '../../../widgets/arabic_text.dart';

class CourseCard extends StatelessWidget {
  final CourseModel course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: .antiAlias,
    child: InkWell(
      onTap: () => context.go(RoutesPath.lessonsOf(course.id)),
      child: Padding(
        padding: const .all(16),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            ArabicText(course.arabicTitle, size: 24),
            Text(course.title, style: context.textStyles.pageTitle),
            const SizedBox(height: 4),
            Text(course.subtitle, style: context.textStyles.secondary),
          ],
        ),
      ),
    ),
  );
}
