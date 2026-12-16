abstract final class RoutesPath {
  static const courses = '/';
  static const lessons = '/courses/:courseId';
  static const lesson = '/lessons/:lessonId';

  static String lessonsOf(String courseId) => '/courses/$courseId';

  static String lessonOf(int lessonId) => '/lessons/$lessonId';
}
