part of 'lesson_cubit.dart';

@freezed
abstract class LessonState with _$LessonState {
  const factory LessonState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    LessonModel? lesson,
    VideoModel? video,
  }) = _Initial;
}
