import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../pages/book/book_page.dart';
import '../pages/courses/courses_page.dart';
import '../pages/history/history_page.dart';
import '../pages/lesson/lesson_page.dart';
import '../pages/lessons/lessons_page.dart';
import '../pages/main/main_page.dart';
import '../pages/minutes/minute_page.dart';
import '../pages/minutes/minutes_page.dart';
import '../pages/notebook/notebook_page.dart';
import '../pages/quiz/quiz_page.dart';
import '../pages/review/review_page.dart';
import '../pages/settings/settings_page.dart';
import '../pages/speak/speak_page.dart';
import '../pages/tutor/tutor_page.dart';
import '../pages/typing/typing_page.dart';
import 'routes_path.dart';

/// Root navigator key: helpers outside the widget tree (toast, dialogs)
/// take their context from here.
final rootNavigatorKey = GlobalKey<NavigatorState>();

int _lessonId(GoRouterState state) =>
    int.tryParse(state.pathParameters['lessonId']!) ?? -1;

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: RoutesPath.courses,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => MainPage(shell: shell),
      branches: [
        StatefulShellBranch(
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
              path: RoutesPath.minutes,
              builder: (_, _) => const MinutesPage(),
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (_, state) => MinutePage(
                    id: int.tryParse(state.pathParameters['id']!) ?? -1,
                  ),
                ),
              ],
            ),
            GoRoute(
              path: RoutesPath.history,
              builder: (_, _) => const HistoryPage(),
            ),
            GoRoute(
              path: RoutesPath.lesson,
              builder: (_, state) => LessonPage(lessonId: _lessonId(state)),
              routes: [
                // Full screen, above the tab bar.
                GoRoute(
                  path: 'quiz',
                  parentNavigatorKey: rootNavigatorKey,
                  // Slides up like an iOS sheet.
                  pageBuilder: (_, state) => CupertinoPage(
                    fullscreenDialog: true,
                    child: QuizPage(lessonId: _lessonId(state)),
                  ),
                ),
                GoRoute(
                  path: 'book',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (_, state) => CupertinoPage(
                    fullscreenDialog: true,
                    child: BookPage(lessonId: _lessonId(state)),
                  ),
                ),
                GoRoute(
                  path: 'notebook',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (_, state) => CupertinoPage(
                    fullscreenDialog: true,
                    child: NotebookPage(lessonId: _lessonId(state)),
                  ),
                ),
                GoRoute(
                  path: 'typing',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (_, state) => CupertinoPage(
                    fullscreenDialog: true,
                    child: TypingPage(lessonId: _lessonId(state)),
                  ),
                ),
                GoRoute(
                  path: 'listen',
                  parentNavigatorKey: rootNavigatorKey,
                  pageBuilder: (_, state) => CupertinoPage(
                    fullscreenDialog: true,
                    child: QuizPage(
                      lessonId: _lessonId(state),
                      listening: true,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.review,
              builder: (_, _) => const ReviewPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.speak,
              builder: (_, _) => const SpeakPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.tutor,
              builder: (_, _) => const TutorPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.settings,
              builder: (_, _) => const SettingsPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);
