part of 'lesson_cubit.dart';

@freezed
abstract class LessonState with _$LessonState {
  const factory LessonState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    LessonModel? lesson,
    VideoModel? video,

    /// Best quiz percent; null when never taken.
    int? bestScore,

    /// How many times the notebook task was finished.
    @Default(0) int notebookTimes,

    /// Open step: words, explanation, examples, practice.
    @Default(0) int step,
  }) = _Initial;
}
