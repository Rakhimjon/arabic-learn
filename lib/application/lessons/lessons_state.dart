part of 'lessons_cubit.dart';

@freezed
abstract class LessonsState with _$LessonsState {
  const LessonsState._();

  const factory LessonsState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    CourseModel? course,
    @Default([]) List<LessonModel> lessons,

    /// Best quiz percent by lesson id.
    @Default({}) Map<int, int> scores,
  }) = _Initial;

  /// The first lesson is always open; each next one after the previous is passed.
  int get passedCount =>
      lessons.where((l) => Progress.passed(scores[l.id])).length;

  bool isOpen(int index) =>
      index == 0 || Progress.passed(scores[lessons[index - 1].id]);
}
