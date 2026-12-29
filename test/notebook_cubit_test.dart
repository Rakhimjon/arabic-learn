//
//  notebook_cubit_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Notebook task: what is given, its steps, and what a wrong word does.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/application/notebook/notebook_cubit.dart';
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

final _lessons = [
  for (final json
      in jsonDecode(File('assets/content/madinah1.json').readAsStringSync())
          as List)
    LessonModel.fromJson(json),
];

class _Content implements ContentFacade {
  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async =>
      right(_lessons.firstWhere((l) => l.id == lessonId));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('every lesson is written in full after enough turns', () {
    for (final lesson in _lessons) {
      final words = <String>{}, sentences = <String>{};
      for (var times = 0; times < 20; times++) {
        final tasks = NotebookCubit.tasksOf(lesson, 'uz', times);
        final own = tasks.where((t) => t.part == .own);
        expect(own.length, lesson.words.length < 2 ? lesson.words.length : 2);
        for (final t in tasks) {
          if (t.part == .word) words.add(t.arabic);
          if (t.part == .dictation) sentences.add(t.arabic);
        }
      }
      expect(words, {for (final w in lesson.words) w.arabic});
      expect(sentences, {for (final e in lesson.examples) e.arabic});
    }
  });

  test('a word of your own comes with a lesson sentence that has it', () {
    final own = NotebookCubit.tasksOf(
      _lessons.first,
      'uz',
      0,
    ).where((t) => t.part == .own).first;
    expect(own.arabic, 'مَسْجِدٌ');
    expect(own.sample, 'هٰذَا مَسْجِدٌ.');
  });

  test(
    'copy, cover, compare; a wrong word comes back and is reviewed',
    () async {
      final dir = Directory.systemTemp.createTempSync('notebook');
      Hive.init(dir.path);
      final cache = AppCache(_Service(await Hive.openBox('app')));
      final lesson = _lessons.first;
      final later = DateTime.now().add(const Duration(days: 9));
      await cache.addToDeck([
        for (final w in lesson.words)
          WordCard(
            arabic: w.arabic,
            meaning: w.english,
            lessonId: 1,
            box: 4,
            due: later,
          ),
      ]);
      final cubit = NotebookCubit(_Content(), cache);
      await cubit.load(1, 'uz');
      final first = cubit.state.task!;
      expect(cubit.state.queue.length, 10);
      expect(cubit.state.step, NotebookStep.look);

      await cubit.rate(right: true);
      expect(cubit.state.index, 0, reason: 'no step is skipped');
      cubit.cover();
      expect(cubit.state.step, NotebookStep.write);
      await cubit.written();
      expect(cubit.state.step, NotebookStep.compare);
      await cubit.rate(right: false);
      expect(cubit.state.queue.last, first);
      expect(cubit.state.missed, {first.arabic});
      final card = cache.deck.firstWhere((c) => c.arabic == first.arabic);
      expect(card.box, 1);
      expect(card.isDue(DateTime.now()), isTrue);

      while (cubit.state.task != null) {
        expect(cache.notebookTimes(1), 0);
        cubit.cover();
        await cubit.written();
        await cubit.rate(right: true);
      }
      expect(cubit.state.index, 11);
      expect(cache.notebookTimes(1), 1);
      expect(cache.activeDays, isNotEmpty);
      await cache.resetProgress();
      expect(cache.notebookTimes(1), 0);

      await cubit.close();
      await Hive.close();
      dir.deleteSync(recursive: true);
    },
  );
}
