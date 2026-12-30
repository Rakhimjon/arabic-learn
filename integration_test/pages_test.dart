//
//  pages_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  Opens the pages behind the tabs on a real phone and answers one listening
//  question. The learner's progress stays: it uses the lesson the learner is
//  on, and a practice that is not finished saves nothing. Always run it with
//  --no-uninstall, as tabs_test.dart.
//

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/main.dart' as app;
import 'package:arabic_learn/presentation/pages/book/book_page.dart';
import 'package:arabic_learn/presentation/pages/courses/courses_page.dart';
import 'package:arabic_learn/presentation/pages/history/history_page.dart';
import 'package:arabic_learn/presentation/pages/lesson/lesson_page.dart';
import 'package:arabic_learn/presentation/pages/lessons/lessons_page.dart';
import 'package:arabic_learn/presentation/pages/minutes/minute_page.dart';
import 'package:arabic_learn/presentation/pages/minutes/minutes_page.dart';
import 'package:arabic_learn/presentation/pages/notebook/notebook_page.dart';
import 'package:arabic_learn/presentation/pages/quiz/quiz_page.dart';
import 'package:arabic_learn/presentation/pages/typing/typing_page.dart';
import 'package:arabic_learn/presentation/routes/app_router.dart';
import 'package:arabic_learn/presentation/routes/routes_path.dart';
import 'package:arabic_learn/presentation/widgets/ios_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('every page behind the tabs opens', (tester) async {
    // The app sets its own error widget; the test must put the old one back.
    final errorWidget = ErrorWidget.builder;
    app.main();
    for (var i = 0; i < 60 && !tester.any(find.byType(CoursesPage)); i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    ErrorWidget.builder = errorWidget;
    expect(find.byType(CoursesPage), findsOneWidget);

    final lesson = di<AppCache>().lastLessonId ?? 1;
    for (final (path, page) in [
      (RoutesPath.lessonsOf('madinah1'), LessonsPage),
      (RoutesPath.minutes, MinutesPage),
      (RoutesPath.minuteOf(9001), MinutePage),
      (RoutesPath.history, HistoryPage),
      (RoutesPath.lessonOf(lesson), LessonPage),
      (RoutesPath.bookOf(lesson), BookPage),
      (RoutesPath.notebookOf(lesson), NotebookPage),
      (RoutesPath.typingOf(lesson), TypingPage),
      (RoutesPath.quizOf(lesson), QuizPage),
      (RoutesPath.listenOf(lesson), QuizPage),
    ]) {
      router.go(path);
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      expect(find.byType(page), findsOneWidget, reason: path);
      // The page has its content, not a spinner or an error.
      for (final p in tester.widgetList<IosPage>(
        find.descendant(of: find.byType(page), matching: find.byType(IosPage)),
      )) {
        expect(
          p.status?.isSuccess ?? true,
          isTrue,
          reason: '$path ${p.status}',
        );
      }
    }

    // The listening practice is open: answer its first question.
    final cubit = tester
        .element(find.text(Words.close.str).last)
        .read<QuizCubit>();
    final question = cubit.state.question!;
    final option = question.kind == .picture
        ? find
              .descendant(
                of: find.byType(GridView),
                matching: find.byType(CupertinoButton),
              )
              .at(question.answerIndex)
        : find.text(question.options[question.answerIndex]);
    await tester.ensureVisible(option);
    await tester.tap(option);
    await tester.pump(const Duration(seconds: 1));
    expect(cubit.state.correct, 1);

    final next = find.text(Words.next.str);
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pump(const Duration(seconds: 1));
    expect(cubit.state.index, 1);

    // Leave before the end, so nothing is saved.
    await tester.tap(find.text(Words.close.str).last);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(QuizPage), findsNothing);
  });
}
