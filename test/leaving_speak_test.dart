//
//  leaving_speak_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  The Speak tab stays alive behind the others: leaving it must turn off its
//  mic and its sound, and the next line must not start under the old sound.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/application/speak/speak_cubit.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/history.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:arabic_learn/presentation/pages/main/main_page.dart';
import 'package:arabic_learn/presentation/pages/speak/speak_page.dart';
import 'package:dartz/dartz.dart' hide State;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class _Cache extends Fake implements AppCache {
  @override
  Stream<void> get deckChanges => const Stream.empty();

  @override
  List<WordCard> get deck => const [];

  @override
  List<WordCard> dueCards(DateTime now) => const [];

  @override
  int? get lastLessonId => 1;

  @override
  Future<void> logToday(
    HistoryKind kind, {
    int? lessonId,
    int? percent,
  }) async {}

  @override
  Future<void> markMissed(Iterable<String> arabic) async {}
}

class _Content extends Fake implements ContentFacade {
  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async {
    final all =
        jsonDecode(File('assets/content/madinah1.json').readAsStringSync())
            as List;
    return right(LessonModel.fromJson(all.first));
  }
}

class _Speech extends Fake implements SpeechService {
  var stops = 0;

  @override
  var micOn = false;

  @override
  Future<void> stop() async => stops++;
}

class _Texts extends AssetLoader {
  const _Texts();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/uz-UZ.json').readAsStringSync());
}

void main() {
  testWidgets('leaving the Speak tab turns off its mic and sound', (
    tester,
  ) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugin.csdcorp.com/speech_to_text'),
      (call) async {
        calls.add(call.method);
        return call.method == 'locales' ? ['ar-SA:Arabic'] : true;
      },
    );
    final speech = _Speech();
    final cubit = SpeakCubit(_Content(), _Cache());
    di
      ..registerSingleton<AppCache>(_Cache())
      ..registerSingleton<SpeechService>(speech)
      ..registerFactory<SpeakCubit>(() => cubit);
    addTearDown(di.reset);
    final router = GoRouter(
      initialLocation: '/speak',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => MainPage(shell: shell),
          branches: [
            for (final path in [
              '/',
              '/review',
              '/speak',
              '/tutor',
              '/settings',
            ])
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: path,
                    builder: (_, _) =>
                        path == '/speak' ? const SpeakPage() : Text(path),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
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
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            routerConfig: router,
          ),
        ),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await settle();
    cubit.setMode(.fromMeaning);
    await settle();
    final mic = find.byType(AnimatedContainer);
    await tester.ensureVisible(mic);
    await tester.tap(mic);
    await tester.pump();
    expect(speech.micOn, isTrue);

    final stops = speech.stops;
    calls.clear();
    router.go('/');
    await settle();
    expect(calls, contains('cancel'));
    expect(speech.micOn, isFalse);
    expect(speech.stops, greaterThan(stops));

    // The same line waits when the learner comes back.
    router.go('/speak');
    await settle();
    expect(mic, findsOneWidget);

    // The next line: the old one goes silent.
    cubit
      ..setMode(.byEar)
      ..showText()
      ..hideText()
      ..reveal();
    await settle();
    final before = speech.stops;
    await cubit.rate(.hard);
    await settle();
    expect(cubit.state.index, 1);
    expect(speech.stops, greaterThan(before));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 30));
  });
}
