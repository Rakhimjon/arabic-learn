//
//  typing_cubit_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Typing in Arabic: the keys have every letter the lessons need, the first
//  wrong letter is found, and a wrong word comes back.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/application/typing/typing_cubit.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:arabic_learn/presentation/pages/typing/widgets/arabic_keys.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _Service implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<LessonModel> _lessons(String file) => [
  for (final json in jsonDecode(File(file).readAsStringSync()) as List)
    LessonModel.fromJson(json),
];

final _first = _lessons('assets/content/madinah1.json').first;

class _Content implements ContentFacade {
  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async =>
      right(_first);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('the keys can type every word and sentence of every lesson', () {
    final keys = {
      ' ',
      for (final row in arabicKeyRows)
        for (final (_, letters) in row) ...letters.split(''),
    };
    final files = Directory('assets/content').listSync().where(
      (f) => RegExp(r'(madinah|bayna)\d\.json$').hasMatch(f.path),
    );
    expect(files.length, 7);
    for (final file in files) {
      for (final lesson in _lessons(file.path)) {
        for (final text in [
          for (final w in lesson.words) w.arabic,
          for (final e in lesson.examples) e.arabic,
        ]) {
          final letters = lettersOf(text);
          expect(letters, isNotEmpty, reason: text);
          expect(keys, containsAll(letters.split('').toSet()), reason: text);
        }
      }
    }
  });

  test('the first wrong letter', () {
    expect(lettersOf('مَا هٰذَا؟ هٰذَا مِفْتَاحٌ.'), 'ما هذا هذا مفتاح');
    const word = 'مِفْتَاحٌ';
    expect(typingMistake(word, 'مفتاح '), isNull);
    expect(typingMistake(word, 'مفطاح'), (need: 'ت', got: 'ط'));
    expect(typingMistake(word, 'مفتح'), (need: 'ا', got: null));
    expect(typingMistake(word, 'مفتا'), (need: 'ح', got: null));
    expect(typingMistake(word, 'ميفتاح'), (need: null, got: 'ي'));
    expect(typingMistake(word, 'مفتاحن'), (need: null, got: 'ن'));
    expect(typingMistake('أَبٌ', 'اب'), (need: 'أ', got: 'ا'));
    expect(typingMistake('هٰذَا بَيْتٌ', 'هذابيت'), (need: ' ', got: null));
  });

  test('a keyboard of any language types by position', () {
    String? letters(PhysicalKeyboardKey key, {bool shift = false, String? c}) =>
        arabicLettersOf(
          KeyDownEvent(
            physicalKey: key,
            logicalKey: LogicalKeyboardKey.keyA,
            character: c,
            timeStamp: Duration.zero,
          ),
          shift: shift,
        );
    expect(letters(.keyF, c: 'f'), 'ب');
    expect(letters(.keyF, c: 'а'), 'ب', reason: 'a Russian layout');
    expect(letters(.keyH, c: 'H', shift: true), 'أ');
    expect(letters(.keyF, c: 'F', shift: true), 'ب');
    expect(letters(.semicolon, c: ';'), 'ك');
    expect(letters(.keyQ, c: 'ة'), 'ة', reason: 'an Arabic layout is on');
    expect(letters(.tab), isNull);
    expect(letters(.digit1, c: '1'), isNull);
  });

  test('a wrong word is shown, comes back and is reviewed', () async {
    final dir = Directory.systemTemp.createTempSync('typing');
    Hive.init(dir.path);
    final cache = AppCache(_Service(await Hive.openBox('app')));
    await cache.addToDeck([
      for (final w in _first.words)
        WordCard(
          arabic: w.arabic,
          meaning: w.english,
          lessonId: 1,
          box: 4,
          due: DateTime.now().add(const Duration(days: 9)),
        ),
    ]);
    final cubit = TypingCubit(_Content(), cache);
    await cubit.load(1, 'uz');
    final first = cubit.state.task!;
    expect(cubit.state.queue.length, 8);

    await cubit.next();
    expect(cubit.state.index, 0, reason: 'no line is skipped');
    cubit
      ..type(' ')
      ..type('ل')
      ..type('ا')
      ..erase();
    expect(cubit.state.typed, 'ل');
    await cubit.check();
    cubit.type('ب');
    expect(cubit.state.typed, 'ل', reason: 'already checked');
    expect(cubit.state.missed, {first.arabic});
    expect(cache.deck.firstWhere((c) => c.arabic == first.arabic).box, 1);
    await cubit.next();
    expect(cubit.state.queue.last, first);

    while (cubit.state.task != null) {
      expect(cache.typingTimes(1), 0);
      lettersOf(cubit.state.task!.arabic).split('').forEach(cubit.type);
      await cubit.check();
      expect(cubit.state.mistake, isNull);
      await cubit.next();
    }
    expect(cubit.state.index, 9);
    expect(cache.typingTimes(1), 1);
    expect(cache.notebookTimes(1), 0);
    await cache.resetProgress();
    expect(cache.typingTimes(1), 0);

    await cubit.close();
    await Hive.close();
    dir.deleteSync(recursive: true);
  });
}
