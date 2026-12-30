//
//  history_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  The daily history: what is logged, older days, sync and reset.
//

import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/application/review/review_cubit.dart';
import 'package:arabic_learn/common/theme/themes.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/course_model.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/content/minute_model.dart';
import 'package:arabic_learn/domain/models/progress/history.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:arabic_learn/domain/models/progress/progress_merge.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:arabic_learn/presentation/pages/history/history_page.dart';
import 'package:dartz/dartz.dart' show Either, left, right;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart' show Builder, MaterialApp, Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive.dart';

class _Service extends Fake implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);
}

List<Map<String, dynamic>> _content(String name) =>
    (jsonDecode(File('assets/content/$name.json').readAsStringSync()) as List)
        .cast();

class _Content extends Fake implements ContentFacade {
  var offline = false;

  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async =>
      right(LessonModel.fromJson(_content('madinah1').first));

  @override
  Future<Either<dynamic, List<CourseModel>>> courses() async =>
      right([for (final j in _content('courses')) CourseModel.fromJson(j)]);

  @override
  Future<Either<dynamic, List<MinuteModel>>> minutes() async => offline
      ? left('offline')
      : right([for (final j in _content('minutes')) MinuteModel.fromJson(j)]);
}

class _Texts extends AssetLoader {
  const _Texts();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/uz-UZ.json').readAsStringSync());
}

void main() {
  late Directory dir;
  late Box box;
  late AppCache cache;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('history');
    Hive.init(dir.path);
    box = await Hive.openBox('app');
    cache = AppCache(_Service(box));
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test('a day keeps the best score and counts the rest', () async {
    await cache.saveLessonScore(3, 90);
    await cache.saveLessonScore(3, 40);
    await cache.logToday(.listening, lessonId: 3, percent: 0);
    await cache.countNotebook(3);
    await cache.countTyping(3);
    await cache.countTyping(3);
    await cache.logToday(.speak);

    final day = cache.history.single;
    expect(Progress.dayKey(day.day), Progress.dayKey(DateTime.now()));
    expect(day.items, [
      (kind: HistoryKind.quiz, lessonId: 3, value: 90),
      (kind: HistoryKind.listening, lessonId: 3, value: 0),
      (kind: HistoryKind.notebook, lessonId: 3, value: 1),
      (kind: HistoryKind.typing, lessonId: 3, value: 2),
      (kind: HistoryKind.speak, lessonId: null, value: 1),
    ]);
  });

  test('a reviewed card is counted once', () async {
    await cache.addToDeck([
      WordCard(arabic: 'w', meaning: 'en', lessonId: 1, due: DateTime.now()),
    ]);
    expect(cache.history, isEmpty, reason: 'opening a lesson is no practice');
    final cubit = ReviewCubit(cache)
      ..load()
      ..flip();
    await cubit.answer(knewIt: true);
    expect(cache.history.single.items, [
      (kind: HistoryKind.review, lessonId: null, value: 1),
    ]);
    await cubit.close();
  });

  test('days from before the history show without details, newest first', () {
    final days = historyOf(
      [20261231, 20270102, 20270101],
      {
        '20270101': {'review': 4, 'from_a_newer_version': 1},
      },
    );
    expect(
      [for (final d in days) d.day],
      [DateTime(2027, 1, 2), DateTime(2027, 1, 1), DateTime(2026, 12, 31)],
    );
    expect([for (final d in days) d.items.length], [0, 1, 0]);
  });

  test('only the newest result of a lesson asks to repeat it', () {
    final days = historyOf([], {
      '20270103': {'quiz_1': 100, 'quiz_2': 79, 'review': 3},
      '20270102': {'quiz_1': 60, 'quiz_2': 90, 'listening_1': 50},
      '20270101': {'listening_1': 40},
    });
    expect(
      [
        for (final (i, day) in days.indexed)
          for (final item in day.items)
            if (needsRepeat(days, i, item)) (i, item.kind, item.lessonId),
      ],
      [(0, HistoryKind.quiz, 2), (1, HistoryKind.listening, 1)],
    );
  });

  test('history comes over from another device, and reset clears it', () async {
    await cache.logToday(.review);
    await cache.importProgress(
      'me',
      mergeProgress(cache.exportProgress('me'), {
        'days': [20260105],
        'history': {
          '20260105': {'quiz_201': 80},
        },
      }),
    );
    expect(cache.history, hasLength(2));
    expect(cache.history.last.items, [
      (kind: HistoryKind.quiz, lessonId: 201, value: 80),
    ]);
    await cache.resetProgress();
    expect(cache.history, isEmpty);
    expect(box.keys.where((k) => '$k'.startsWith('log_')), isEmpty);
  });

  test('a restart right after the last question keeps missed words', () async {
    final later = DateTime.now().add(const Duration(days: 9));
    final cubit = QuizCubit(_Content(), cache);
    await cubit.load(1, 'uz');
    await cache.addToDeck([
      for (final w in cubit.state.lesson!.words)
        WordCard(
          arabic: w.arabic,
          meaning: w.english,
          lessonId: 1,
          box: 4,
          due: later,
        ),
    ]);
    while (true) {
      final q = cubit.state.question!;
      if (q.kind.selfMarked) {
        cubit.mark(false);
      } else if (q.kind == .build) {
        cubit.check();
      } else {
        cubit.answer((q.answerIndex + 1) % q.options.length);
      }
      if (cubit.state.index < cubit.state.questions.length - 1) {
        await cubit.next();
        continue;
      }
      final missed = cubit.state.missed;
      expect(missed, isNotEmpty);
      final finishing = cubit.next();
      cubit.restart('uz');
      await finishing;
      expect({
        for (final c in cache.deck)
          if (c.box == 1) c.arabic,
      }, missed);
      break;
    }
    await cubit.close();
  });

  testWidgets('every kind of row fits on a small phone', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 1400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final content = _Content()..offline = true;
    di
      ..registerSingleton<AppCache>(cache)
      ..registerSingleton<ContentFacade>(content);
    addTearDown(di.reset);
    await tester.runAsync(
      () => cache.importProgress('me', {
        'days': [20261228, 20261230],
        'history': {
          '20261230': {
            'quiz_203': 90,
            'quiz_9001': 67,
            'listening_1064': 100,
            'notebook_1': 2,
            'typing_1': 1,
            'review': 12,
            'speak': 10,
            'tutor': 4,
          },
        },
      }),
    );
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const HistoryPage()),
        for (final page in ['lessons', 'minutes'])
          GoRoute(
            path: '/$page/:id',
            builder: (_, state) => Text(state.uri.path),
          ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      EasyLocalization(
        path: 'assets/tr',
        supportedLocales: const [Locale('uz', 'UZ')],
        startLocale: const Locale('uz', 'UZ'),
        saveLocale: false,
        assetLoader: const _Texts(),
        child: Builder(
          builder: (context) => MaterialApp.router(
            theme: AppTheme.theme(.light),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routerConfig: router,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Test'), findsNothing, reason: 'no rows without names');
    content.offline = false;
    await tester.tap(find.text('Qayta urinish'));
    await tester.pumpAndSettle();

    for (final text in [
      'Madinah Book 2 · 3-dars',
      '90%',
      '1 daqiqada arabcha',
      'Men kimman?',
      'Bayna Yadayk 1 · 64-dars',
      '2 marta',
      '12 ta karta',
      '10 marta',
      '4 marta',
      'Qayta ishlang',
      'Bu kuni mashq qilgansiz',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    for (final (row, page) in [
      ('Madinah Book 2 · 3-dars', '/lessons/203'),
      ('Men kimman?', '/minutes/9001'),
    ]) {
      await tester.tap(find.text(row));
      await tester.pumpAndSettle();
      expect(find.text(page), findsOneWidget);
      router.pop();
      await tester.pumpAndSettle();
    }
  });
}
