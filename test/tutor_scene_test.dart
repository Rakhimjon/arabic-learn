//
//  tutor_scene_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 25.12.2026.
//
//  Role-play with the tutor: the rules it gets, how a scene starts and ends,
//  and what is read aloud.
//

import 'dart:async';

import 'package:arabic_learn/application/tutor/tutor_cubit.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/history.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:arabic_learn/infrastructure/services/sync/sync_service.dart';
import 'package:arabic_learn/infrastructure/services/tutor/tutor_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

const _lesson = LessonModel(
  id: 1,
  title: 'هٰذَا',
  topic: '',
  explanation: '',
  words: [WordModel(arabic: 'كِتَابٌ', english: 'book')],
);

class _Tutor extends Fake implements TutorService {
  var rules = '';
  final asked = <String>[];
  var answer = 'أَهْلًا!';

  /// The network hangs: no answer and no error.
  var silent = false;

  Stream<String> _never() async* {
    await Completer<void>().future;
  }

  @override
  void startOnline(String instructions) => rules = instructions;

  @override
  Stream<String> askOnline(String question) {
    asked.add(question);
    if (silent) return _never();
    return Stream.value(answer);
  }

  @override
  Future<bool> isInstalled() async => false;
}

class _Content extends Fake implements ContentFacade {
  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async =>
      right(_lesson);
}

class _Cache extends Fake implements AppCache {
  final logged = <HistoryKind>[];

  @override
  Future<void> logToday(
    HistoryKind kind, {
    int? lessonId,
    int? percent,
  }) async => logged.add(kind);

  @override
  int? get lastLessonId => 1;

  @override
  int tutorAsked(DateTime now) => 0;

  @override
  Future<void> countTutorQuestion(DateTime now) async {}
}

class _Speech extends Fake implements SpeechService {
  final spoken = <String>[];

  @override
  Future<bool> prepare([String? text]) async => true;

  @override
  Future<void> speak(String text, {bool slower = false}) async =>
      spoken.add(text);

  @override
  Future<void> stop() async {}
}

class _Sync extends Fake implements SyncService {
  @override
  Future<bool> ready() async => true;
}

void main() {
  late _Tutor tutor;
  late _Speech speech;
  late TutorCubit cubit;
  late _Cache cache;

  setUp(() async {
    tutor = _Tutor();
    speech = _Speech();
    cache = _Cache();
    cubit = TutorCubit(tutor, _Content(), cache, speech, _Sync());
    await cubit.init('Uzbek');
  });

  tearDown(() => cubit.close());

  test('the rules give the role, the goal and the lesson words', () {
    for (final scene in TutorScene.values) {
      final rules = TutorCubit.instructions(
        'Uzbek',
        scene: scene,
        lesson: _lesson,
      );
      expect(rules, contains(scene.role));
      expect(rules, contains(scene.goal));
      expect(rules, contains('كِتَابٌ = book'));
      expect(rules, contains('ONLY in very simple Arabic'));
      expect(rules, contains('new paragraph in simple Uzbek'));
    }
  });

  test('a scene starts with a greeting and a new chat ends it', () async {
    await cubit.startScene(.bookshop);
    expect(tutor.rules, contains('bookseller'));
    expect(tutor.asked, ['السَّلَامُ عَلَيْكُمْ!']);
    expect(cubit.state.messages.map((m) => m.isUser), [true, false]);
    expect(cubit.state.inArabic, isTrue);
    expect(speech.spoken, ['أَهْلًا!']);

    await cubit.newChat();
    expect(cubit.state.scene, isNull);
    expect(cubit.state.messages, isEmpty);
    expect(cubit.state.inArabic, isFalse);
    expect(tutor.rules, isNot(contains('bookseller')));
  });

  test('the closing notes, which quote mistakes, are not read aloud', () async {
    tutor.answer = 'مَعَ السَّلَامَةِ!\n\n«هذه كتاب» emas, هٰذَا كِتَابٌ.';
    await cubit.startScene(.bookshop);
    expect(speech.spoken.single, 'مَعَ السَّلَامَةِ!');
  });

  test('an answer that comes in another tab is not read aloud', () async {
    cubit.isShown = false;
    await cubit.startScene(.bookshop);
    expect(cubit.state.messages.last.isUser, isFalse);
    expect(speech.spoken, isEmpty);
  });

  test('a normal chat in the app language is not read aloud', () async {
    await cubit.ask('Salom');
    expect(speech.spoken, isEmpty);
  });

  test('the history counts answered questions of the learner', () async {
    await cubit.startScene(.bookshop);
    expect(cache.logged, isEmpty, reason: 'the app sent the greeting');
    await cubit.ask('بِكَمْ هٰذَا؟');
    await cubit.newChat();
    await cubit.ask('Salom');
    expect(cache.logged, [HistoryKind.tutor, HistoryKind.tutor]);
    tutor.answer = '';
    await cubit.ask('Salom');
    expect(cache.logged, hasLength(2));
  });

  testWidgets('a hanging network ends in a notice, not a locked chat', (
    tester,
  ) async {
    tutor.silent = true;
    cubit.ask('Salom');
    await tester.pump(TutorCubit.answerTimeout + const Duration(seconds: 1));
    expect(cubit.state.messages.last.notice, TutorNotice.noAnswer);
    expect(cubit.state.isAnswering, isFalse);
  });
}
