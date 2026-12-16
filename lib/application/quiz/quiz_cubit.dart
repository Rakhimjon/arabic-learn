//
//  quiz_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Runs a lesson's quiz and saves the best result.
//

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

  QuizCubit(this._content, this._cache) : super(const .initial());

  Future<void> load(int lessonId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(QuizState.initial(loadStatus: .success(), lesson: value)),
    );
  }

  void answer(int option) {
    if (state.picked != null || state.isFinished) return;
    final right = option == state.question!.answerIndex;
    emit(
      state.copyWith(picked: option, correct: state.correct + (right ? 1 : 0)),
    );
  }

  Future<void> next() async {
    if (state.picked == null) return;
    final index = state.index + 1;
    emit(state.copyWith(index: index, picked: null));
    if (state.isFinished) {
      await _cache.saveLessonScore(state.lesson!.id, state.percent);
    }
  }

  void restart() =>
      emit(QuizState.initial(loadStatus: .success(), lesson: state.lesson));
}
