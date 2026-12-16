import 'package:arabic_learn/application/lesson/lesson_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/status_view.dart';
import 'widgets/lesson_view.dart';

class LessonPage extends StatelessWidget {
  final int lessonId;

  const LessonPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<LessonCubit>()..load(lessonId),
    child: BlocBuilder<LessonCubit, LessonState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text(
            state.lesson == null
                ? ''
                : Words.lessonNumber.tr(args: ['${state.lesson!.number}']),
          ),
        ),
        body: StatusView(
          status: state.loadStatus,
          onRetry: () => context.read<LessonCubit>().load(lessonId),
          builder: (_) => LessonView(lesson: state.lesson!, video: state.video),
        ),
      ),
    ),
  );
}
