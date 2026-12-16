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

  LessonCubit(this._content, this._cache) : super(const .initial());

  Future<void> load(int lessonId) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    // A missing video must not fail the lesson: treat errors as "no video".
    final video = (await _content.video(lessonId)).fold((_) => null, (v) => v);
    result.fold(
      (e) => emit(state.copyWith(loadStatus: .fail(e))),
      (value) => emit(
        state.copyWith(loadStatus: .success(), lesson: value, video: video),
      ),
    );
    // Opening a lesson puts its new words into the review deck.
    final lesson = state.lesson;
    if (lesson == null) return;
    final now = DateTime.now();
    await _cache.addToDeck([
      for (final w in lesson.words)
        WordCard(
          arabic: w.arabic,
          meaning: w.english,
          image: w.image,
          lessonId: lesson.id,
          due: now,
        ),
    ]);
  }
}
