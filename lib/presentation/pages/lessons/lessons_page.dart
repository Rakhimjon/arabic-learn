import 'package:arabic_learn/application/lessons/lessons_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';

import '../../widgets/status_view.dart';
import 'widgets/lesson_tile.dart';

class LessonsPage extends StatelessWidget {
  final String courseId;

  const LessonsPage({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<LessonsCubit>()..load(courseId),
    child: Scaffold(
      appBar: AppBar(title: Text(Words.lessons.str)),
      body: BlocBuilder<LessonsCubit, LessonsState>(
        builder: (context, state) => StatusView(
          status: state.loadStatus,
          onRetry: () => context.read<LessonsCubit>().load(courseId),
          builder: (_) => ListView.separated(
            itemCount: state.lessons.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final lesson = state.lessons[i];
              return LessonTile(
                lesson: lesson,
                isOpen: state.isOpen(i),
                score: state.scores[lesson.id],
                onTap: () async {
                  await context.push(RoutesPath.lessonOf(lesson.id));
                  if (context.mounted) {
                    context.read<LessonsCubit>().refreshScores();
                  }
                },
              );
            },
          ),
        ),
      ),
    ),
  );
}
