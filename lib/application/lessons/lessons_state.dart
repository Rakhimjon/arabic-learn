part of 'lessons_cubit.dart';

@freezed
abstract class LessonsState with _$LessonsState {
  const factory LessonsState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    @Default([]) List<LessonModel> lessons,
  }) = _Initial;
}
