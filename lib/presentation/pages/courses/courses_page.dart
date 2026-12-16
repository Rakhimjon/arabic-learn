import 'package:arabic_learn/application/courses/courses_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/ios_page.dart';
import 'widgets/course_card.dart';

/// One iOS system colour per course, in list order.
const _courseColors = [
  CupertinoColors.systemBlue,
  CupertinoColors.systemGreen,
  CupertinoColors.systemOrange,
  CupertinoColors.systemIndigo,
  CupertinoColors.systemPink,
  CupertinoColors.systemTeal,
];

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<CoursesCubit>()..load(),
    child: BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) => IosPage(
        title: Words.learnArabic.str,
        status: state.loadStatus,
        onRetry: () => context.read<CoursesCubit>().load(),
        slivers: [
          SliverPadding(
            padding: const .fromLTRB(20, 8, 20, 6),
            sliver: SliverToBoxAdapter(child: SectionHeader(Words.courses.str)),
          ),
          SliverPadding(
            padding: const .symmetric(horizontal: 16),
            sliver: SliverList.separated(
              itemCount: state.courses.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, i) {
                final c = state.courses[i];
                return CourseCard(
                  course: c,
                  color: _courseColors[i % _courseColors.length].resolveFrom(
                    context,
                  ),
                  passed: state.passed[c.id] ?? 0,
                  total: state.total[c.id] ?? 0,
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
