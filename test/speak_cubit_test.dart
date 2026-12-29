//
//  speak_cubit_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 25.12.2026.
//
//  The Speak tab: its steps, rounds, and what a rating does to the deck.
//

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:arabic_learn/application/speak/picture_questions.dart';
import 'package:arabic_learn/application/speak/speak_cubit.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _Service implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Content implements ContentFacade {
  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async =>
      lessonId == 404 ? left('missing') : right(_lesson(lessonId));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 11 words and 1 sentence: one full round and a short one.
LessonModel _lesson(int id) => LessonModel(
  id: id,
  title: '',
  topic: '',
  explanation: '',
  words: [
    for (var i = 0; i < 11; i++)
      WordModel(arabic: 'w$i', english: 'en$i', uzbek: 'uz$i'),
  ],
  examples: const [ExampleModel(arabic: 's', english: 'sentence')],
);

void main() {
  late Directory dir;
  late AppCache cache;
  late SpeakCubit cubit;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('speak');
    Hive.init(dir.path);
    cache = AppCache(_Service(await Hive.openBox('app')));
    final now = DateTime.now();
    await cache.addToDeck([
      for (var i = 0; i < 11; i++)
        WordCard(arabic: 'w$i', meaning: 'en$i', lessonId: 1, due: now),
    ]);
    cubit = SpeakCubit(_Content(), cache);
    await cubit.load('uz');
  });

  tearDown(() async {
    await cubit.close();
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  WordCard card(String arabic) =>
      cache.deck.firstWhere((c) => c.arabic == arabic);

  Future<void> say(SpeakRating rating) {
    cubit
      ..showText()
      ..hideText()
      ..reveal();
    return cubit.rate(rating);
  }

  test('by ear: listen, read, say from memory, rate', () async {
    expect(cubit.state.line!.arabic, 'w0');
    expect(cubit.state.line!.meaning, 'uz0');
    expect(cubit.state.step, SpeakStep.listen);
    cubit.reveal(1);
    await cubit.rate(.easy);
    expect(cubit.state.step, SpeakStep.listen, reason: 'no step is skipped');
    expect(cubit.state.index, 0);
    cubit.showText();
    expect(cubit.state.step, SpeakStep.read);
    cubit.hideText();
    expect(cubit.state.step, SpeakStep.say);
    cubit.reveal(0.5);
    expect(cubit.state.step, SpeakStep.rate);
    expect(cubit.state.match, 0.5);
    await cubit.rate(.ok);
    expect(cubit.state.line!.arabic, 'w1');
    expect(cubit.state.step, SpeakStep.listen);
    expect(cubit.state.match, isNull);
  });

  test('from meaning starts with saying it', () {
    cubit.setMode(.fromMeaning);
    expect(cubit.state.step, SpeakStep.say);
    expect(cubit.state.line!.arabic, 'w0');
  });

  test('a hard line comes back at the end of the round', () async {
    await say(.hard);
    for (var i = 1; i < SpeakCubit.roundSize; i++) {
      await say(.ok);
    }
    expect(cubit.state.line!.arabic, 'w0');
    await say(.ok);
    expect(cubit.state.line, isNull);
    expect(cubit.state.lineCount, SpeakCubit.roundSize);
  });

  test('the next round takes the next lines, then the first again', () {
    cubit.nextRound();
    expect(cubit.state.queue.map((l) => l.arabic), ['w10', 's']);
    cubit.nextRound();
    expect(cubit.state.line!.arabic, 'w0');
  });

  test('easy moves a due card up once, not on every practice', () async {
    await say(.easy);
    expect(card('w0').box, 2);
    cubit
      ..setMode(.fromMeaning)
      ..reveal();
    await cubit.rate(.easy);
    expect(card('w0').box, 2);
  });

  test('hard sends a known word back to today, ok changes nothing', () async {
    final now = DateTime.now();
    await cache.saveCard(card('w0').answered(knewIt: true, now: now));
    await say(.hard);
    expect(card('w0').box, 1);
    expect(card('w0').isDue(DateTime.now()), isTrue);
    await say(.ok);
    expect(card('w1').box, 1);
    expect(card('w1').isNew, isTrue);
  });

  test('a sentence has no card, but the day counts', () async {
    cubit.nextRound();
    await say(.ok);
    await say(.easy);
    expect(cache.deck.length, 11);
    expect(cache.activeDays, hasLength(1));
  });

  test('another lesson starts over, the same one keeps its place', () async {
    await say(.ok);
    await cubit.load('uz');
    expect(cubit.state.index, 1);
    await cache.setLastLesson(102);
    await cubit.load('uz');
    expect(cubit.state.index, 0);
    expect(cubit.state.number, 2);
  });

  test('questions about pictures use the right form and are taught', () async {
    WordCard thing(String arabic) => WordCard(
      arabic: arabic,
      meaning: arabic,
      image: 'x',
      lessonId: 1,
      due: DateTime(2026),
    );
    final deck = [
      for (final a in [...masculineThings, ...feminineThings]) thing(a),
      thing('طَبِيبٌ'),
    ];
    for (final (lesson, forms) in [
      (1, {'هٰذَا'}),
      (2, {'هٰذَا', 'ذٰلِكَ'}),
      (6, {'هٰذَا', 'هٰذِهِ'}),
      (7, {'هٰذَا', 'هٰذِهِ', 'ذٰلِكَ', 'تِلْكَ'}),
      (1010, {'هٰذَا', 'هٰذِهِ'}),
    ]) {
      final used = <String>{};
      for (final q in pictureQuestions(deck, lesson, 'en', Random(1))) {
        final [yesNo, pointer, word] = q.arabic.replaceAll('.', '').split(' ');
        final [asks, askedWord] = q.question!.replaceAll('؟', '').split(' ');
        for (final (p, w) in [
          (pointer, word),
          (asks.substring(2), askedWord),
        ]) {
          used.add(p);
          expect(
            {'هٰذِهِ', 'تِلْكَ'}.contains(p),
            feminineThings.contains(w),
            reason: '$p $w',
          );
        }
        expect(yesNo, word == askedWord ? 'نَعَمْ،' : 'لَا،');
        expect(word, q.meaning);
        expect(word, isNot('طَبِيبٌ'));
      }
      expect(used, forms, reason: 'lesson $lesson');
    }
    expect(
      pictureQuestions(deck.take(3).toList(), 1, 'en', Random(1)),
      isEmpty,
    );
  });

  test('every word asked about is in a lesson, with a picture', () {
    final pictured = {
      for (final file in Directory('assets/content').listSync())
        if (RegExp(r'(madinah|bayna)\d\.json$').hasMatch(file.path))
          for (final lesson
              in jsonDecode(File(file.path).readAsStringSync()) as List)
            for (final w in lesson['words'] as List)
              if (w['image'] != null) w['arabic'],
    };
    expect(pictured, containsAll(masculineThings));
    expect(pictured, containsAll(feminineThings));
    expect(masculineThings.intersection(feminineThings), isEmpty);
  });

  test('the question mode opens once enough words are known', () async {
    expect(cubit.state.canAnswer, isFalse);
    await cache.addToDeck([
      for (final a in masculineThings.take(5))
        WordCard(
          arabic: a,
          meaning: a,
          image: 'x',
          lessonId: 1,
          due: DateTime.now(),
        ),
    ]);
    await cubit.load('uz');
    expect(cubit.state.canAnswer, isTrue);
    cubit.setMode(.answer);
    expect(cubit.state.queue.length, 5);
    expect(cubit.state.step, SpeakStep.say);
    final deck = cache.deck.length;
    cubit.reveal();
    await cubit.rate(.easy);
    expect(cache.deck.length, deck);
  });

  test('a picture corrected in the lesson is corrected on the card', () async {
    WordCard leg(String? image) => WordCard(
      arabic: 'رِجْلٌ',
      meaning: 'a leg',
      meaningUz: 'oyoq',
      image: image,
      lessonId: 6,
      box: 3,
      due: DateTime(2027),
    );
    await cache.addToDeck([leg('man')]);
    await cache.addToDeck([leg(null)]);
    expect(card('رِجْلٌ').image, isNull);
    expect(card('رِجْلٌ').box, 3);
  });

  test('a lesson that failed to load can be tried again', () async {
    await cache.setLastLesson(404);
    await cubit.load('uz');
    expect(cubit.state.loadStatus.isFail, isTrue);
    await cache.setLastLesson(1);
    await cubit.load('uz');
    expect(cubit.state.loadStatus.isSuccess, isTrue);
  });
}
