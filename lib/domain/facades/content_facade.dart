import 'package:dartz/dartz.dart';

import '../models/content/course_model.dart';
import '../models/content/lesson_model.dart';

abstract class ContentFacade {
  Future<Either<dynamic, List<CourseModel>>> courses();

  Future<Either<dynamic, List<LessonModel>>> lessons(String courseId);

  Future<Either<dynamic, LessonModel>> lesson(int lessonId);
}
