//
//  quiz_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Runs a lesson's practice: word exercises made from the lesson's words,
//  its grammar questions, sentences to build, then one to say and one to
//  write. Saves the best result and sends missed words back to review.
//  Listening mode is Arabic only: hear and pick, no translation.
//

import 'dart:convert';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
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

  /// All word picture names, for wrong picture options in listening mode.
  var _pictures = const <String>[];

  /// What each picture shows, in Uzbek.
  var _picturesUz = const <String, String>{};

  Future<void> load(int lessonId, String lang, {bool listening = false}) async {
    emit(state.copyWith(loadStatus: .loading()));
    if (listening && _pictures.isEmpty) {
      _pictures = await _pictureNames();
      _picturesUz = Map.from(
        jsonDecode(
          await rootBundle.loadString('assets/content/pictures_uz.json'),
        ),
      );
    }
    final result = await _content.lesson(lessonId);
    if (isClosed) return;
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        QuizState.initial(
          loadStatus: .success(),
          lesson: value,
          listening: listening,
          questions: _build(value, lang, listening),
        ),
      ),
    );
  }

  List<Exercise> _build(LessonModel lesson, String lang, bool listening) =>
      listening
      ? buildListening(lesson, _pictures, _random)
      : buildExercises(lesson, lang, _random);

  static Future<List<String>> _pictureNames() async {
    const folder = 'assets/images/words/';
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return [
      for (final a in manifest.listAssets())
        if (a.startsWith(folder) && a.endsWith('.svg'))
          a.substring(folder.length, a.length - 4),
    ];
  }

  /// Name of a picture for a screen reader; the file names are English.
  String pictureLabel(String picture, String lang) =>
      (lang == 'uz' ? _picturesUz[picture] : null) ??
      picture.replaceAll('_', ' ');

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
    if (state.isFinished) await _finish();
  }

  Future<void> next() async {
    if (state.picked == null) return;
    emit(state.copyWith(index: state.index + 1, picked: null, built: []));
    if (state.isFinished) await _finish();
  }

  /// Listening does not count as the lesson's quiz: it opens no lesson.
  Future<void> _finish() async {
    // Read before the first wait: a restart clears them.
    final lessonId = state.lesson!.id, percent = state.percent;
    final missed = state.missed;
    if (state.listening) {
      await _cache.logToday(.listening, lessonId: lessonId, percent: percent);
    } else {
      await _cache.saveLessonScore(lessonId, percent);
    }
    await _cache.markMissed(missed);
  }

  void restart(String lang) => emit(
    QuizState.initial(
      loadStatus: .success(),
      lesson: state.lesson,
      listening: state.listening,
      questions: _build(state.lesson!, lang, state.listening),
    ),
  );
}

/// Up to 6 word exercises (meaning, Arabic, listen in turn), the lesson's
/// grammar questions in the user's language, up to 2 sentences to build (or
/// to join from two short ones),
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
      final others = _wrongWords(word, lesson.words, lang, random);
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
  // Lessons with sentences to join ask those instead.
  final joins = [...lesson.joins]..shuffle(random);
  for (final e in (joins.isEmpty ? sentences : joins).take(2)) {
    result.add(
      Exercise(
        kind: .build,
        prompt: e.meaningIn(lang),
        arabic: e.arabic,
        tiles: _shuffledTiles(e.arabic, random),
        parts: e.parts,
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

/// Words to offer next to [word], shuffled. Never two with one meaning: both
/// could be right, and some are one word in two spellings (مِئَتَانِ, مِائَتَانِ).
List<WordModel> _wrongWords(
  WordModel word,
  List<WordModel> words,
  String lang,
  Random random,
) {
  final seen = {word.meaningIn(lang)};
  return [
    for (final w in [...words]..shuffle(random))
      if (seen.add(w.meaningIn(lang))) w,
  ];
}

/// Words of [sentence], shuffled until the order changes, so the answer is
/// never given away.
List<String> _shuffledTiles(String sentence, Random random) {
  final tiles = sentence.split(' ');
  for (var i = 0; i < 5 && tiles.join(' ') == sentence; i++) {
    tiles.shuffle(random);
  }
  return tiles;
}

/// Arabic-only listening, no meanings: hear a word and pick its picture,
/// see a picture and pick its word, hear a word or sentence and pick it,
/// put a heard sentence in order, then say one after the voice.
List<Exercise> buildListening(
  LessonModel lesson,
  List<String> pictures,
  Random random,
) {
  final result = <Exercise>[];
  if (lesson.words.length < 2) return result;
  final pictured = [
    for (final w in lesson.words)
      if (w.image != null) w,
  ]..shuffle(random);
  for (var i = 0; i < min(4, pictured.length); i++) {
    final word = pictured[i];
    final image = word.image!;
    if (i.isEven) {
      // The lesson's own pictures first, then any others.
      final near = [for (final w in pictured) w.image!]..shuffle(random);
      final far = [...pictures]..shuffle(random);
      final wrong = {...near, ...far}..remove(image);
      final choices = [image, ...wrong.take(3)]..shuffle(random);
      if (choices.length < 2) continue;
      result.add(
        Exercise(
          kind: .picture,
          arabic: word.arabic,
          options: choices,
          answerIndex: choices.indexOf(image),
        ),
      );
    } else {
      // Words with the same picture would make two right answers.
      final others = _wrongWords(
        word,
        [
          for (final w in lesson.words)
            if (w.image != image) w,
        ],
        'en',
        random,
      );
      if (others.isEmpty) continue;
      final choices = [word, ...others.take(3)]..shuffle(random);
      result.add(
        Exercise(
          kind: .look,
          prompt: image,
          arabic: word.arabic,
          options: [for (final c in choices) c.arabic],
          answerIndex: choices.indexOf(word),
        ),
      );
    }
  }
  Exercise listen(String arabic, List<String> all) {
    final others = [...all.where((a) => a != arabic)]..shuffle(random);
    final choices = [arabic, ...others.take(3)]..shuffle(random);
    return Exercise(
      kind: .listen,
      arabic: arabic,
      options: choices,
      answerIndex: choices.indexOf(arabic),
    );
  }

  final words = [for (final w in lesson.words) w.arabic];
  final plain = [
    for (final w in lesson.words)
      if (w.image == null) w,
  ]..shuffle(random);
  for (final word in plain.take(max(2, 6 - result.length))) {
    final others = _wrongWords(word, lesson.words, 'en', random);
    result.add(listen(word.arabic, [for (final w in others) w.arabic]));
  }
  final sentences = [for (final e in lesson.examples) e.arabic];
  if (sentences.length >= 2) {
    for (final s in ([...sentences]..shuffle(random)).take(2)) {
      result.add(listen(s, sentences));
    }
  }
  final build = [
    for (final s in sentences)
      if (s.split(' ').length case final n when n >= 3 && n <= 7) s,
  ];
  if (build.isNotEmpty) {
    final s = build[random.nextInt(build.length)];
    result.add(
      Exercise(kind: .build, arabic: s, tiles: _shuffledTiles(s, random)),
    );
  }
  final say = [
    for (final s in sentences)
      if (s.split(' ').length case final n when n >= 2 && n <= 5) s,
  ];
  result.add(
    Exercise(
      kind: .speak,
      arabic: say.isEmpty
          ? words[random.nextInt(words.length)]
          : say[random.nextInt(say.length)],
    ),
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
  final want = [
    for (final word in target.split(RegExp(r'\s+')))
      if (plainArabic(word) case final plain when plain.isNotEmpty)
        // A spoken tanwin may be written as a letter: كتابن or كتابا.
        if (RegExp('[\u064B-\u064D]').hasMatch(word))
          {
            plain,
            '$plainن',
            '$plainا',
            if (plain.endsWith('ه'))
              '${plain.substring(0, plain.length - 1)}تن',
          }
        else
          {plain},
  ];
  if (want.isEmpty) return 0;
  final said = plainArabic(heard);
  // Recognizers split and join words their own way.
  if (said.replaceAll(' ', '') == want.map((w) => w.first).join()) return 1;
  final got = said.split(' ').toSet();
  return want.where((w) => w.any(got.contains)).length / want.length;
}
