import 'package:arabic_learn/application/courses/courses_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';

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
  CupertinoColors.systemPurple,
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
          if (state.next != null)
            SliverToBoxAdapter(child: _ContinueCard(state: state)),
          SliverToBoxAdapter(
            child: CupertinoListSection.insetGrouped(
              children: [
                CupertinoListTile(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
                  leading: const Icon(CupertinoIcons.headphones),
                  title: Text(Words.minuteArabic.str, maxLines: 4),
                  subtitle: Text(Words.minuteArabicDesc.str, maxLines: 4),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => context.push(RoutesPath.minutes),
                ),
                CupertinoListTile(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
                  leading: const Icon(CupertinoIcons.calendar),
                  title: Text(Words.history.str, maxLines: 4),
                  subtitle: Text(Words.historyDesc.str, maxLines: 4),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => context.push(RoutesPath.history),
                ),
              ],
            ),
          ),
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

/// Next lesson to open, with the day streak and today's review count.
class _ContinueCard extends StatelessWidget {
  final CoursesState state;

  const _ContinueCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final lesson = state.next!;
    final colors = context.appColors;
    final footer = [
      if (state.streak > 0) Words.streakDays.tr(args: ['${state.streak}']),
      if (state.due > 0) Words.dueWords.tr(args: ['${state.due}']),
    ].join('  ·  ');
    return CupertinoListSection.insetGrouped(
      header: SectionHeader(Words.continueLearning.str),
      footer: footer.isEmpty ? null : SectionFooter(footer),
      children: [
        CupertinoListTile(
          padding: const .symmetric(horizontal: 16, vertical: 12),
          leadingSize: 44,
          leading: Container(
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: .circular(10),
            ),
            child: Icon(CupertinoIcons.play_fill, color: colors.onPrimary),
          ),
          title: Text(
            lesson.topicIn(context.locale.languageCode),
            maxLines: 4,
            style: context.textStyles.headline,
          ),
          subtitle: Text(
            '${state.nextCourse!.title} · ${Words.lessonNumber.tr(args: ['${lesson.number}'])}',
            maxLines: 3,
          ),
          trailing: const CupertinoListTileChevron(),
          onTap: () => context.push(RoutesPath.lessonOf(lesson.id)),
        ),
      ],
    );
  }
}
