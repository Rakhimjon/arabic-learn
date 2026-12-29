//
//  notebook_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Notebook task of a lesson, done on paper: copy a few words and write them
//  from memory, write sentences by ear, then sentences of your own.
//

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../quiz/quiz_cubit.dart' show plainArabic;
import '../var_status.dart';

part 'notebook_cubit.freezed.dart';
part 'notebook_state.dart';

@injectable
class NotebookCubit extends Cubit<NotebookState> {
  final ContentFacade _content;
  final AppCache _cache;

  NotebookCubit(this._content, this._cache) : super(const .initial());

  static const wordCount = 5, dictationCount = 3, ownCount = 2;

  int? _lessonId;

  Future<void> load(int lessonId, String lang) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    if (isClosed) return;
    result.fold((e) => emit(state.copyWith(loadStatus: .fail(e))), (lesson) {
      _lessonId = lesson.id;
      final queue = tasksOf(lesson, lang, _cache.notebookTimes(lesson.id));
      emit(
        NotebookState.initial(
          loadStatus: .success(),
          number: lesson.number,
          queue: queue,
          step: _firstStep(queue.firstOrNull),
        ),
      );
    });
  }

  /// The task for a lesson done [times] times before: each time goes on to
  /// the next words and sentences, so that all of them get written.
  static List<NotebookTask> tasksOf(
    LessonModel lesson,
    String lang,
    int times,
  ) {
    final words = _turn(lesson.words, wordCount, times);
    final samples = {
      for (final w in words)
        w: lesson.examples.where((e) => _uses(e.arabic, w.arabic)).firstOrNull,
    };
    // A word with a sentence to look at is easier to use.
    final own = [
      ...words.where((w) => samples[w] != null),
      ...words.where((w) => samples[w] == null),
    ].take(ownCount);
    return [
      for (final w in words)
        (
          part: .word,
          arabic: w.arabic,
          meaning: w.meaningIn(lang),
          sample: null,
        ),
      for (final e in _turn(lesson.examples, dictationCount, times))
        (
          part: .dictation,
          arabic: e.arabic,
          meaning: e.meaningIn(lang),
          sample: null,
        ),
      for (final w in own)
        (
          part: .own,
          arabic: w.arabic,
          meaning: w.meaningIn(lang),
          sample: samples[w]?.arabic,
        ),
    ];
  }

  static List<T> _turn<T>(List<T> all, int count, int times) =>
      all.length <= count
      ? all
      : [for (var i = 0; i < count; i++) all[(times * count + i) % all.length]];

  /// The sentence has the word itself, also with "the" or "and" before it.
  static bool _uses(String sentence, String word) {
    final plain = plainArabic(word).replaceFirst(RegExp('^ال'), '');
    return plainArabic(sentence)
        .split(' ')
        .any((w) => {plain, 'ال$plain', 'و$plain', 'وال$plain'}.contains(w));
  }

  static NotebookStep _firstStep(NotebookTask? task) =>
      task?.part == .word ? .look : .write;

  /// Copied: cover the word and write it from memory.
  void cover() {
    if (state.step == .look) emit(state.copyWith(step: .write));
  }

  /// Written: show the answer. A sentence of your own has none.
  Future<void> written() async {
    final task = state.task;
    if (task == null || state.step != .write) return;
    if (task.part == .own) return _next();
    emit(state.copyWith(step: .compare));
  }

  /// A wrong line is written again at the end; a wrong word also goes back
  /// to today's review.
  Future<void> rate({required bool right}) async {
    final task = state.task;
    if (task == null || state.step != .compare) return;
    if (!right && task.part == .word) await _cache.markMissed([task.arabic]);
    if (!isClosed) await _next(again: right ? null : task);
  }

  Future<void> _next({NotebookTask? again}) async {
    final queue = [...state.queue, ?again];
    final index = state.index + 1;
    emit(
      state.copyWith(
        queue: queue,
        index: index,
        step: _firstStep(queue.elementAtOrNull(index)),
        missed: {...state.missed, if (again?.part == .word) again!.arabic},
      ),
    );
    if (index == queue.length) await _cache.countNotebook(_lessonId!);
  }
}
