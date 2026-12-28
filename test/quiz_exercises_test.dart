//
//  quiz_exercises_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Practice exercises made from a lesson: language, answers and sentence tiles.
//

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const lesson = LessonModel(
    id: 1,
    title: 'هٰذَا',
    topic: 'This is',
    explanation: '',
    words: [
      WordModel(arabic: 'بَيْتٌ', english: 'a house', uzbek: 'uy'),
      WordModel(arabic: 'بَابٌ', english: 'a door', uzbek: 'eshik'),
      WordModel(arabic: 'قَلَمٌ', english: 'a pen', uzbek: 'ruchka'),
      WordModel(arabic: 'كِتَابٌ', english: 'a book'),
    ],
    examples: [
      ExampleModel(
        arabic: 'هٰذَا بَيْتٌ كَبِيرٌ',
        english: 'This is a big house.',
      ),
    ],
    quiz: [
      QuizQuestionModel(
        question: 'English only',
        options: ['a', 'b'],
        answerIndex: 0,
      ),
      QuizQuestionModel(
        question: 'Both',
        questionUz: 'Ikkalasi',
        options: ['a', 'b'],
        answerIndex: 1,
      ),
    ],
  );

  test('word exercises point at the right answer, in Uzbek', () {
    final list = buildExercises(lesson, 'uz', Random(1));
    final words = list.where((e) => !e.kind.selfMarked && e.kind != .question);
    expect(words, hasLength(4));
    for (final e in words) {
      final word = lesson.words.firstWhere((w) => w.arabic == e.arabic);
      expect(e.answer, e.kind == .meaning ? word.meaningIn('uz') : word.arabic);
    }
    expect(words.firstWhere((e) => e.arabic == 'كِتَابٌ').prompt, 'a book');
  });

  test('grammar questions without Uzbek are skipped in Uzbek only', () {
    List<String> prompts(String lang) => [
      for (final e in buildExercises(lesson, lang, Random(1)))
        if (e.kind == .question) e.prompt,
    ];
    expect(prompts('uz'), ['Ikkalasi']);
    expect(prompts('en'), ['English only', 'Both']);
  });

  test('sentence tiles are the words of the sentence, shuffled', () {
    for (var seed = 0; seed < 20; seed++) {
      final build = buildExercises(
        lesson,
        'en',
        Random(seed),
      ).lastWhere((e) => e.kind == .build);
      expect(build.kind, ExerciseKind.build);
      expect([...build.tiles]..sort(), [...build.arabic!.split(' ')]..sort());
      expect(build.tiles.join(' '), isNot(build.arabic));
    }
  });

  test('a lesson with sentences to join asks them instead', () {
    const join = ExampleModel(
      parts: ['وَصَلْتُ.', 'أَتَّصِلُ بِكَ.'],
      arabic: 'إِذَا وَصَلْتُ اتَّصَلْتُ بِكَ.',
      english: 'When I arrive, I will call you.',
    );
    final builds = buildExercises(
      lesson.copyWith(joins: [join]),
      'en',
      Random(1),
    ).where((e) => e.kind == .build);
    expect(builds.single.arabic, join.arabic);
    expect(builds.single.parts, join.parts);
  });

  test('grammar question options are shuffled with the answer kept', () {
    for (var seed = 0; seed < 10; seed++) {
      final q = buildExercises(
        lesson,
        'uz',
        Random(seed),
      ).firstWhere((e) => e.kind == .question);
      expect(q.answer, 'b');
    }
  });

  test('ends with one exercise to say and one word to write', () {
    final list = buildExercises(lesson, 'uz', Random(3));
    expect(list[list.length - 2].kind, ExerciseKind.speak);
    expect(list.last.kind, ExerciseKind.write);
    expect(lesson.words.map((w) => w.arabic), contains(list.last.arabic));
  });

  test('speech match ignores harakat and letter variants', () {
    expect(speechMatch('هٰذَا بَيْتٌ كَبِيرٌ', 'هذا بيت كبير'), 1);
    expect(speechMatch('مَدْرَسَةٌ', 'مدرسه.'), 1);
    expect(speechMatch('أَنَا', 'انا'), 1);
    expect(speechMatch('هٰذَا بَيْتٌ كَبِيرٌ', 'هذا بيت'), closeTo(0.67, 0.01));
    expect(speechMatch('بَيْتٌ', ''), 0);
    // The tanwin was said, and written as a letter.
    expect(speechMatch('كِتَابٌ', 'كتابن'), 1);
    expect(speechMatch('مَدْرَسَةٌ', 'مدرستن'), 1);
    expect(speechMatch('عَبْدُ اللّٰهِ', 'عبدالله'), 1);
    // Another word stays wrong: masculine for feminine, plural for one.
    expect(speechMatch('مَدْرَسَةٌ', 'مدرس'), 0);
    expect(speechMatch('مُدَرِّسٌ', 'مدرسون'), 0);
  });

  test('listening is Arabic only, with pictures and the right answers', () {
    final pictured = lesson.copyWith(
      words: [
        const WordModel(arabic: 'بَيْتٌ', english: 'a house', image: 'house'),
        const WordModel(arabic: 'بَابٌ', english: 'a door', image: 'door'),
        const WordModel(arabic: 'بُيُوتٌ', english: 'houses', image: 'house'),
        const WordModel(arabic: 'قَلَمٌ', english: 'a pen'),
      ],
      examples: [
        const ExampleModel(arabic: 'هٰذَا بَيْتٌ كَبِيرٌ', english: ''),
        const ExampleModel(arabic: 'ذٰلِكَ بَابٌ', english: ''),
      ],
    );
    for (var seed = 0; seed < 30; seed++) {
      final all = buildListening(pictured, [
        'cat',
        'sun',
        'tree',
      ], Random(seed));
      final kinds = all.map((e) => e.kind).toSet();
      expect(kinds, containsAll([ExerciseKind.picture, ExerciseKind.look]));
      expect(kinds, isNot(contains(ExerciseKind.meaning)));
      expect(all.last.kind, ExerciseKind.speak);
      for (final e in all) {
        if (e.kind == .picture) {
          // One right picture, no duplicates: houses and house share one.
          expect(e.options.toSet().length, e.options.length);
          expect(e.answer, e.arabic);
        } else if (e.kind == .look) {
          expect(e.answer, e.arabic);
          // No other word with the same picture among the options.
          final same = {
            'house': ['بَيْتٌ', 'بُيُوتٌ'],
            'door': ['بَابٌ'],
          };
          expect(e.options.where(same[e.prompt]!.contains).length, 1);
        } else if (!e.kind.selfMarked) {
          expect(e.options, contains(e.answer));
        }
      }
    }
    expect(buildListening(lesson.copyWith(words: []), [], Random(1)), isEmpty);
  });

  test('no question of any lesson has two right answers', () {
    final courses = Directory('assets/content')
        .listSync()
        .whereType<File>()
        .where((f) => RegExp(r'(madinah|bayna)\d').hasMatch(f.path));
    expect(courses, isNotEmpty);
    for (final file in courses) {
      final lessons = (jsonDecode(file.readAsStringSync()) as List)
          .cast<Map<String, dynamic>>()
          .map(LessonModel.fromJson);
      for (final lesson in lessons) {
        for (final lang in ['uz', 'en']) {
          for (var seed = 0; seed < 10; seed++) {
            final picks = [
              ...buildExercises(lesson, lang, Random(seed)),
              ...buildListening(lesson, const [], Random(seed)),
            ];
            for (final e in picks) {
              if (!{
                ExerciseKind.meaning,
                ExerciseKind.arabic,
                ExerciseKind.listen,
                ExerciseKind.look,
              }.contains(e.kind)) {
                continue;
              }
              final meanings = [
                for (final o in e.options)
                  lesson.words
                          .where((w) => w.arabic == o)
                          .firstOrNull
                          ?.meaningIn(
                            e.prompt.isEmpty || e.kind == .look ? 'en' : lang,
                          ) ??
                      o,
              ];
              expect(
                meanings.toSet().length,
                e.options.length,
                reason: '${lesson.id} $lang ${e.kind.name}: ${e.options}',
              );
              expect(e.options.length, greaterThan(1));
            }
          }
        }
      }
    }
  });
}
