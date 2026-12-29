//
//  speak_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 25.12.2026.
//
//  Speak tab: say the last opened lesson's words and sentences from memory,
//  in short rounds, then rate yourself. The rating feeds the review deck.
//

import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../var_status.dart';
import 'picture_questions.dart';

part 'speak_cubit.freezed.dart';
part 'speak_state.dart';

@injectable
class SpeakCubit extends Cubit<SpeakState> {
  final ContentFacade _content;
  final AppCache _cache;

  /// Short rounds, so a hard line comes back while it is still fresh.
  static const roundSize = 10;

  SpeakCubit(this._content, this._cache) : super(const .initial());

  var _lines = const <SpeakLine>[];

  /// Where the current round starts in [_lines].
  var _from = 0;
  int? _lessonId;
  String? _lang;

  /// Loads the last opened lesson; the same lesson keeps its round.
  Future<void> load(String lang) async {
    final id = _cache.lastLessonId ?? 1;
    if (id == _lessonId && lang == _lang) {
      // Opening the lesson may have added words since.
      emit(state.copyWith(canAnswer: _questions().isNotEmpty));
      return;
    }
    _lessonId = id;
    _lang = lang;
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(id);
    // Another lesson was opened meanwhile: its own load shows it.
    if (isClosed || id != _lessonId || lang != _lang) return;
    result.fold(
      (e) {
        _lessonId = null;
        emit(state.copyWith(loadStatus: .fail(e)));
      },
      (lesson) {
        _lines = linesOf(lesson, lang);
        _from = 0;
        final canAnswer = _questions().isNotEmpty;
        emit(
          state.copyWith(
            loadStatus: .success(),
            number: lesson.number,
            canAnswer: canAnswer,
            mode: state.mode == .answer && !canAnswer ? .byEar : state.mode,
          ),
        );
        _startRound();
      },
    );
  }

  /// Words first, then the sentences that use them.
  static List<SpeakLine> linesOf(LessonModel lesson, String lang) => [
    for (final w in lesson.words)
      (
        arabic: w.arabic,
        meaning: w.meaningIn(lang),
        isWord: true,
        question: null,
        image: null,
      ),
    for (final e in lesson.examples)
      (
        arabic: e.arabic,
        meaning: e.meaningIn(lang),
        isWord: false,
        question: null,
        image: null,
      ),
  ];

  /// New questions each time, about every word met so far.
  List<SpeakLine> _questions() =>
      pictureQuestions(_cache.deck, _lessonId!, _lang!, Random());

  /// Starts the same lines again in the other mode.
  void setMode(SpeakMode mode) {
    if (mode == state.mode) return;
    emit(state.copyWith(mode: mode));
    _startRound();
  }

  void _startRound() => emit(
    state.copyWith(
      queue: state.mode == .answer
          ? _questions().take(roundSize).toList()
          : _lines.skip(_from).take(roundSize).toList(),
      index: 0,
      step: _firstStep,
      match: null,
    ),
  );

  SpeakStep get _firstStep => state.mode == .byEar ? .listen : .say;

  /// Next lines of the lesson; after the last ones, from the start.
  void nextRound() {
    if (state.mode == .answer) return _startRound();
    _from += roundSize;
    if (_from >= _lines.length) _from = 0;
    _startRound();
  }

  void showText() {
    if (state.step == .listen) emit(state.copyWith(step: .read));
  }

  void hideText() {
    if (state.step == .read) emit(state.copyWith(step: .say));
  }

  /// Shows the answer, with the share of words heard if the learner spoke.
  void reveal([double? match]) {
    if (state.step == .say) emit(state.copyWith(step: .rate, match: match));
  }

  Future<void> rate(SpeakRating rating) async {
    final line = state.line;
    if (line == null || state.step != .rate) return;
    emit(
      state.copyWith(
        queue: rating == .hard ? [...state.queue, line] : state.queue,
        index: state.index + 1,
        step: _firstStep,
        match: null,
      ),
    );
    await _cache.markActiveToday();
    if (!line.isWord) return;
    if (rating == .hard) return _cache.markMissed([line.arabic]);
    if (rating != .easy) return;
    final now = DateTime.now();
    final card = _cache.deck.where((c) => c.arabic == line.arabic).firstOrNull;
    // Only when due: practising a word five times a day is not five reviews.
    if (card != null && card.isDue(now)) {
      await _cache.saveCard(card.answered(knewIt: true, now: now));
    }
  }
}
