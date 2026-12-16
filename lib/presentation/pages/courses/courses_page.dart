import 'package:arabic_learn/application/courses/courses_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/status_view.dart';
import 'widgets/course_card.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<CoursesCubit>()..load(),
    child: Scaffold(
      appBar: AppBar(title: Text(Words.courses.str)),
      body: BlocBuilder<CoursesCubit, CoursesState>(
        builder: (context, state) => StatusView(
          status: state.loadStatus,
          onRetry: () => context.read<CoursesCubit>().load(),
          builder: (_) => ListView.separated(
            padding: const .all(16),
            itemCount: state.courses.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, i) => CourseCard(course: state.courses[i]),
          ),
        ),
      ),
    ),
  );
}
