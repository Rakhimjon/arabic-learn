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

    /// Lesson for the Continue card, and its course.
    LessonModel? next,
    CourseModel? nextCourse,

    /// Days in a row with practice.
    @Default(0) int streak,

    /// Flashcards due now.
    @Default(0) int due,
  }) = _Initial;
}
