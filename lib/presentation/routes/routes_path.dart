abstract final class RoutesPath {
  static const courses = '/';
  static const lessons = '/courses/:courseId';
  static const lesson = '/lessons/:lessonId';
  static const quiz = '/lessons/:lessonId/quiz';
  static const minutes = '/minutes';
  static const history = '/history';
  static const review = '/review';
  static const speak = '/speak';
  static const tutor = '/tutor';
  static const settings = '/settings';

  static String lessonsOf(String courseId) => '/courses/$courseId';

  static String lessonOf(int lessonId) => '/lessons/$lessonId';

  static String minuteOf(int id) => '/minutes/$id';

  static String quizOf(int lessonId) => '/lessons/$lessonId/quiz';

  static String bookOf(int lessonId) => '/lessons/$lessonId/book';

  static String listenOf(int lessonId) => '/lessons/$lessonId/listen';

  static String notebookOf(int lessonId) => '/lessons/$lessonId/notebook';

  static String typingOf(int lessonId) => '/lessons/$lessonId/typing';
}
