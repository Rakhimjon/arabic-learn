part of 'courses_cubit.dart';

@freezed
abstract class CoursesState with _$CoursesState {
  const factory CoursesState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    @Default([]) List<CourseModel> courses,

    /// Lesson count by course id.
    @Default({}) Map<String, int> total,

    /// Passed lessons by course id.
    @Default({}) Map<String, int> passed,
  }) = _Initial;
}
