import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../pages/courses/courses_page.dart';
import '../pages/lesson/lesson_page.dart';
import '../pages/lessons/lessons_page.dart';
import 'routes_path.dart';

/// Root navigator key: helpers outside the widget tree (toast, dialogs)
/// take their context from here.
final rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: RoutesPath.courses,
  routes: [
    GoRoute(
      path: RoutesPath.courses,
      builder: (_, _) => const CoursesPage(),
      routes: [
        GoRoute(
          path: RoutesPath.lessons.substring(1),
          builder: (_, state) =>
              LessonsPage(courseId: state.pathParameters['courseId']!),
        ),
      ],
    ),
    GoRoute(
      path: RoutesPath.lesson,
      builder: (_, state) => LessonPage(
        lessonId: int.tryParse(state.pathParameters['lessonId']!) ?? -1,
      ),
    ),
  ],
);
