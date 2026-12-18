//
//  quiz_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Runs a lesson's practice: word exercises made from the lesson's words,
//  its grammar questions, sentences to build, then one to say and one to
//  write. Saves the best result and sends missed words back to review.
//

import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../var_status.dart';

part 'quiz_cubit.freezed.dart';
part 'quiz_state.dart';

@injectable
class QuizCubit extends Cubit<QuizState> {
  final ContentFacade _content;
  final AppCache _cache;
  final _random = Random();

  QuizCubit(this._content, this._cache) : super(const .initial());

  Future<void> load(int lessonId, String lang) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        QuizState.initial(
          loadStatus: .success(),
          lesson: value,
          questions: buildExercises(value, lang, _random),
        ),
      ),
    );
  }

  void answer(int option) {
    final q = state.question;
    if (q == null || state.picked != null) return;
    final right = option == q.answerIndex;
    emit(
      state.copyWith(
        picked: option,
        correct: state.correct + (right ? 1 : 0),
        missed: right || q.kind == .question
            ? state.missed
            : {...state.missed, q.arabic!},
      ),
    );
  }

  void addTile(int tile) {
    if (state.picked != null || state.built.contains(tile)) return;
    emit(state.copyWith(built: [...state.built, tile]));
  }

  void removeTile(int position) {
    if (state.picked != null) return;
    emit(state.copyWith(built: [...state.built]..removeAt(position)));
  }

  void check() {
    final q = state.question;
    if (q == null || q.kind != .build || state.picked != null) return;
    final right = state.built.map((i) => q.tiles[i]).join(' ') == q.arabic;
    emit(
      state.copyWith(
        picked: right ? 0 : 1,
        correct: state.correct + (right ? 1 : 0),
      ),
    );
  }

  /// Speak and write: the recognizer or the learner says if it was right.
  void mark(bool right) {
    final q = state.question;
    if (q == null || !q.kind.selfMarked || state.picked != null) return;
    emit(
      state.copyWith(
        picked: right ? 0 : 1,
        correct: state.correct + (right ? 1 : 0),
        missed: right || q.kind != .write
            ? state.missed
            : {...state.missed, q.arabic!},
      ),
    );
  }

  /// "Can't speak now": drop the exercise instead of counting it wrong.
  Future<void> skip() async {
    if (state.picked != null || state.question == null) return;
    emit(
      state.copyWith(questions: [...state.questions]..removeAt(state.index)),
    );
    if (state.isFinished) {
      await _cache.saveLessonScore(state.lesson!.id, state.percent);
      await _cache.markMissed(state.missed);
    }
  }

  Future<void> next() async {
    if (state.picked == null) return;
    emit(state.copyWith(index: state.index + 1, picked: null, built: []));
    if (state.isFinished) {
      await _cache.saveLessonScore(state.lesson!.id, state.percent);
      await _cache.markMissed(state.missed);
    }
  }

  void restart(String lang) => emit(
    QuizState.initial(
      loadStatus: .success(),
      lesson: state.lesson,
      questions: buildExercises(state.lesson!, lang, _random),
    ),
  );
}

/// Up to 6 word exercises (meaning, Arabic, listen in turn), the lesson's
/// grammar questions in the user's language, up to 2 sentences to build,
/// then one short sentence (or word) to say and one word to write.
List<Exercise> buildExercises(LessonModel lesson, String lang, Random random) {
  final words = [...lesson.words]..shuffle(random);
  final result = <Exercise>[];
  const kinds = [
    ExerciseKind.meaning,
    ExerciseKind.arabic,
    ExerciseKind.listen,
  ];
  if (words.length >= 2) {
    for (var i = 0; i < min(6, words.length); i++) {
      final word = words[i];
      final others = [...lesson.words.where((w) => w.arabic != word.arabic)]
        ..shuffle(random);
      final choices = [word, ...others.take(3)]..shuffle(random);
      final kind = kinds[i % kinds.length];
      final showMeaning = kind == .meaning;
      result.add(
        Exercise(
          kind: kind,
          prompt: word.meaningIn(lang),
          arabic: word.arabic,
          options: [
            for (final c in choices) showMeaning ? c.meaningIn(lang) : c.arabic,
          ],
          answerIndex: choices.indexOf(word),
        ),
      );
    }
  }
  for (final q in lesson.quiz) {
    if (lang == 'uz' && q.questionUz == null) continue;
    final uz = lang == 'uz';
    final options = uz ? q.optionsUz ?? q.options : q.options;
    // Content often puts the right answer first: shuffle the options.
    final order = [for (var i = 0; i < options.length; i++) i]..shuffle(random);
    result.add(
      Exercise(
        kind: .question,
        prompt: uz ? q.questionUz! : q.question,
        arabic: q.arabic,
        options: [for (final i in order) options[i]],
        answerIndex: order.indexOf(q.answerIndex),
      ),
    );
  }
  final sentences = [
    for (final e in lesson.examples)
      if (e.arabic.split(' ').length case final n when n >= 3 && n <= 7) e,
  ]..shuffle(random);
  for (final e in sentences.take(2)) {
    final tiles = e.arabic.split(' ');
    // Shuffle until the order changes, so the answer is never given away.
    final shuffled = [...tiles];
    for (var i = 0; i < 5 && shuffled.join(' ') == e.arabic; i++) {
      shuffled.shuffle(random);
    }
    result.add(
      Exercise(
        kind: .build,
        prompt: e.meaningIn(lang),
        arabic: e.arabic,
        tiles: shuffled,
      ),
    );
  }
  if (words.isEmpty) return result;
  // Short sentences are easier to say in one breath; else a single word.
  final say = [
    for (final e in lesson.examples)
      if (e.arabic.split(' ').length case final n when n >= 2 && n <= 5) e,
  ];
  if (say.isNotEmpty) {
    final e = say[random.nextInt(say.length)];
    result.add(
      Exercise(kind: .speak, prompt: e.meaningIn(lang), arabic: e.arabic),
    );
  } else {
    final w = words.last;
    result.add(
      Exercise(kind: .speak, prompt: w.meaningIn(lang), arabic: w.arabic),
    );
  }
  final w = words.first;
  result.add(
    Exercise(kind: .write, prompt: w.meaningIn(lang), arabic: w.arabic),
  );
  return result;
}

final _harakat = RegExp('[\u064B-\u065F\u0670\u0640]');
final _notLetter = RegExp('[^\u0621-\u064A\\s]');

/// Arabic without harakat, tatweel, punctuation and letter variants that
/// speech recognizers write differently (أ إ آ ٱ, ة, ى).
String plainArabic(String text) => text
    .replaceAll(_harakat, '')
    .replaceAll(RegExp('[أإآٱ]'), 'ا')
    .replaceAll('ة', 'ه')
    .replaceAll('ى', 'ي')
    .replaceAll(_notLetter, ' ')
    .trim()
    .split(RegExp(r'\s+'))
    .join(' ');

/// Share of the target's words heard, 0 to 1. Recognizers drop harakat,
/// so only the letters are compared.
double speechMatch(String target, String heard) {
  final want = plainArabic(target).split(' ');
  final got = plainArabic(heard).split(' ').toSet();
  if (want.first.isEmpty) return 0;
  return want.where(got.contains).length / want.length;
}
