import 'package:dartz/dartz.dart';

import '../models/content/book_pages_model.dart';
import '../models/content/course_model.dart';
import '../models/content/lesson_model.dart';
import '../models/content/minute_model.dart';
import '../models/content/video_model.dart';

abstract class ContentFacade {
  Future<Either<dynamic, List<CourseModel>>> courses();

  Future<Either<dynamic, List<LessonModel>>> lessons(String courseId);

  Future<Either<dynamic, LessonModel>> lesson(int lessonId);

  /// The lesson's YouTube video, or null when it has none.
  Future<Either<dynamic, VideoModel?>> video(int lessonId);

  /// The lesson's pages in the printed book, or null when it has none.
  Future<Either<dynamic, BookPagesModel?>> bookPages(int lessonId);

  /// One-minute listening texts, easiest first.
  Future<Either<dynamic, List<MinuteModel>>> minutes();
}
