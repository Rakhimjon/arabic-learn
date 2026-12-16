import 'package:arabic_learn/application/lessons/lessons_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';
import '../../widgets/ios_page.dart';
import 'widgets/lesson_tile.dart';

class LessonsPage extends StatelessWidget {
  final String courseId;

  const LessonsPage({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<LessonsCubit>()..load(courseId),
    child: BlocBuilder<LessonsCubit, LessonsState>(
      builder: (context, state) => IosPage(
        title: state.course?.title ?? Words.lessons.str,
        status: state.loadStatus,
        onRetry: () => context.read<LessonsCubit>().load(courseId),
        slivers: [
          SliverToBoxAdapter(
            child: CupertinoListSection.insetGrouped(
              header: SectionHeader(Words.lessons.str),
              footer: SectionFooter(
                Words.lessonsDone.tr(
                  args: ['${state.passedCount}', '${state.lessons.length}'],
                ),
              ),
              children: [
                for (var i = 0; i < state.lessons.length; i++)
                  LessonTile(
                    lesson: state.lessons[i],
                    isOpen: state.isOpen(i),
                    score: state.scores[state.lessons[i].id],
                    onTap: () =>
                        context.push(RoutesPath.lessonOf(state.lessons[i].id)),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
