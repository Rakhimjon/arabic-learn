//
//  tabs_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  Opens every tab of the real app on a real phone. It answers nothing, so the
//  learner's progress stays. Always run it with --no-uninstall: without that
//  Flutter removes the app at the end, and its progress with it.
//
//  flutter test integration_test/tabs_test.dart --no-uninstall -d <device id>
//

import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/main.dart' as app;
import 'package:arabic_learn/presentation/pages/courses/courses_page.dart';
import 'package:arabic_learn/presentation/pages/review/review_page.dart';
import 'package:arabic_learn/presentation/pages/settings/settings_page.dart';
import 'package:arabic_learn/presentation/pages/speak/speak_page.dart';
import 'package:arabic_learn/presentation/pages/tutor/tutor_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('every tab opens', (tester) async {
    // The app sets its own error widget; the test must put the old one back.
    final errorWidget = ErrorWidget.builder;
    app.main();
    for (var i = 0; i < 60 && !tester.any(find.byType(CoursesPage)); i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    ErrorWidget.builder = errorWidget;
    expect(find.byType(CoursesPage), findsOneWidget);

    for (final (label, page) in [
      (Words.review.str, ReviewPage),
      (Words.speak.str, SpeakPage),
      (Words.tutor.str, TutorPage),
      (Words.settings.str, SettingsPage),
      (Words.lessons.str, CoursesPage),
    ]) {
      await tester.tap(
        find.descendant(
          of: find.byType(CupertinoTabBar),
          matching: find.text(label),
        ),
      );
      // Not pumpAndSettle: a loading spinner never settles.
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(page), findsOneWidget, reason: label);
    }
  });
}
