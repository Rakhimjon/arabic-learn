import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../domain/models/content/video_model.dart';
import '../../domain/models/progress/word_card.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../var_status.dart';

part 'lesson_cubit.freezed.dart';
part 'lesson_state.dart';

@injectable
class LessonCubit extends Cubit<LessonState> {
  final ContentFacade _content;
  final AppCache _cache;

  late final StreamSubscription<void> _sub;

  /// Shows the new best score after the quiz closes.
  LessonCubit(this._content, this._cache) : super(const .initial()) {
    _sub = _cache.progressChanges.listen((_) {
      final id = state.lesson?.id;
      if (id == null) return;
      emit(
        state.copyWith(
          bestScore: _cache.lessonScore(id),
          notebookTimes: _cache.notebookTimes(id),
          typingTimes: _cache.typingTimes(id),
        ),
      );
    });
  }

  @override
  Future<void> close() {
    _sub.cancel();
    return super.close();
  }

  static const steps = 4;

  void setStep(int step) {
    final id = state.lesson?.id;
    if (id == null || step < 0 || step >= steps) return;
    emit(state.copyWith(step: step));
    _cache.saveLessonStep(id, step);
  }

  Future<void> load(int lessonId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    // A missing video must not fail the lesson: treat errors as "no video".
    final video = (await _content.video(lessonId)).fold((_) => null, (v) => v);
    if (isClosed) return;
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        state.copyWith(
          loadStatus: .success(),
          lesson: value,
          video: video,
          bestScore: _cache.lessonScore(value.id),
          notebookTimes: _cache.notebookTimes(value.id),
          typingTimes: _cache.typingTimes(value.id),
          step: _cache.lessonStep(value.id),
        ),
      ),
    );
    // Opening a lesson puts its new words into the review deck.
    final lesson = state.lesson;
    if (lesson == null) return;
    await _cache.setLastLesson(lesson.id);
    final now = DateTime.now();
    await _cache.addToDeck([
      for (final w in lesson.words)
        WordCard(
          arabic: w.arabic,
          meaning: w.english,
          meaningUz: w.uzbek,
          image: w.image,
          lessonId: lesson.id,
          due: now,
        ),
    ]);
  }
}
