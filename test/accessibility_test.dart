//
//  accessibility_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  Accessibility of the main pages: everything that reacts to a tap has a
//  name for screen readers, every word picture has one in Uzbek, and large
//  text fits.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/application/courses/courses_cubit.dart';
import 'package:arabic_learn/application/lesson/lesson_cubit.dart';
import 'package:arabic_learn/application/lessons/lessons_cubit.dart';
import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/application/speak/speak_cubit.dart';
import 'package:arabic_learn/application/tutor/tutor_cubit.dart';
import 'package:arabic_learn/common/theme/themes.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/infrastructure/repositories/content_repository.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:arabic_learn/infrastructure/services/sync/sync_service.dart';
import 'package:arabic_learn/infrastructure/services/tutor/tutor_service.dart';
import 'package:arabic_learn/presentation/routes/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_ce/hive.dart';

class _Service extends Fake implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);
}

class _Texts extends AssetLoader {
  const _Texts();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/uz-UZ.json').readAsStringSync());
}

/// Reads at once: the real bundle would need real time.
class _Files extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async =>
      ByteData.sublistView(File(key).readAsBytesSync());

  @override
  Future<String> loadString(String key, {bool cache = true}) async =>
      File(key).readAsStringSync();
}

class _Speech extends Fake implements SpeechService {
  @override
  Future<bool> prepare([String? text]) async => true;

  @override
  Future<void> speak(String text, {bool slower = false}) async {}

  @override
  Future<void> stop() async {}
}

class _Tutor extends Fake implements TutorService {
  @override
  void startOnline(String instructions) {}

  @override
  Future<bool> isInstalled() async => false;
}

class _Sync extends Fake implements SyncService {
  @override
  Future<bool> ready() async => true;
}

/// The app on its first page, with made-up services and lesson 1 passed.
Future<void> _open(WidgetTester tester, Size size) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  GoogleFonts.config.allowRuntimeFetching = false;
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('plugin.csdcorp.com/speech_to_text'),
    (call) async => call.method == 'locales' ? ['ar-SA:Arabic'] : true,
  );
  final cache = (await tester.runAsync(() async {
    Hive.init(Directory.systemTemp.createTempSync('names').path);
    final cache = AppCache(_Service(await Hive.openBox('app')));
    await cache.saveLessonScore(1, 90);
    return cache;
  }))!;
  final content = ContentRepository.withBundle(_Files());
  final speech = _Speech();
  di
    ..registerSingleton<AppCache>(cache)
    ..registerSingleton<ContentFacade>(content)
    ..registerSingleton<SpeechService>(speech)
    ..registerFactory(() => CoursesCubit(content, cache))
    ..registerFactory(() => LessonsCubit(content, cache))
    ..registerFactory(() => LessonCubit(content, cache))
    ..registerFactory(() => QuizCubit(content, cache))
    ..registerFactory(() => SpeakCubit(content, cache))
    ..registerFactory(
      () => TutorCubit(_Tutor(), content, cache, speech, _Sync()),
    );
  addTearDown(di.reset);
  const uz = Locale('uz', 'UZ');
  await tester.pumpWidget(
    EasyLocalization(
      path: 'assets/tr',
      supportedLocales: const [uz],
      startLocale: uz,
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
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 150));
    await tester.runAsync(() => Future.delayed(Duration.zero));
  }
}

void main() {
  test('every word picture has an Uzbek name', () {
    final names =
        jsonDecode(File('assets/content/pictures_uz.json').readAsStringSync())
            as Map<String, dynamic>;
    expect(names.keys.toSet(), {
      for (final f in Directory('assets/images/words').listSync())
        if (f.path.endsWith('.svg')) f.uri.pathSegments.last.split('.').first,
    });
  });

  testWidgets('taps have names, and large text fits', (tester) async {
    // Wide, because the letters of the test font are.
    await _open(tester, const Size(800, 2400));
    final semantics = tester.ensureSemantics();
    void expectNames(String page) => expect(
      find.semantics.byPredicate((node) {
        final data = node.getSemanticsData();
        return (data.hasAction(.tap) || data.hasAction(.longPress)) &&
            !data.flagsCollection.isTextField &&
            data.label.isEmpty &&
            data.tooltip.isEmpty;
      }).evaluate(),
      // Flutter's own back button keeps its name on the element inside it.
      hasLength(
        find.byType(CupertinoNavigationBarBackButton).evaluate().length,
      ),
      reason: page,
    );

    // What must be on the page, so an empty one does not pass.
    for (final (path, name) in [
      ('/', '1 daqiqada arabcha'),
      ('/courses/madinah1', "Avval oldingi darsning testidan o'ting."),
      ('/lessons/1', 'Tinglash: بَيْتٌ'),
      ('/minutes/9001', 'Samarqanddan'),
      ('/tutor', 'Yuborish'),
      ('/speak', 'Arabcha ayting'),
    ]) {
      router.go(path);
      await _settle(tester);
      expect(
        find.bySemanticsLabel(RegExp(RegExp.escape(name))),
        findsWidgets,
        reason: path,
      );
      expectNames(path);
    }

    // The first listening question of lesson 1 has four pictures.
    router.go('/lessons/1/listen');
    await _settle(tester);
    final cubit = tester
        .element(find.text('اِسْتَمِعْ وَاخْتَرِ الصُّورَةَ'))
        .read<QuizCubit>();
    for (final picture in cubit.state.question!.options) {
      expect(
        find.bySemanticsLabel(cubit.pictureLabel(picture, 'uz')),
        findsWidgets,
      );
    }
    expectNames('/lessons/1/listen');

    semantics.dispose();

    // Large text on an iPhone SE. A row that is too wide fails the test by
    // itself. In this test, because the router is one for the whole file.
    tester.view.physicalSize = const Size(375, 667);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final path in ['/', '/courses/madinah1', '/minutes/9001']) {
      router.go(path);
      await _settle(tester);
    }
    expect(
      tester.getRect(find.text('Gapirish')).top,
      greaterThanOrEqualTo(
        tester.getRect(find.byIcon(CupertinoIcons.mic)).bottom,
      ),
    );

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 30));
  });
}
