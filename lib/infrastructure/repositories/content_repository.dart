import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/book_pages_model.dart';
import '../../domain/models/content/course_model.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../domain/models/content/minute_model.dart';
import '../../domain/models/content/video_model.dart';

/// Lessons bundled with the app (copied from the iOS app's Resources).
/// Each file is read when first needed and then kept in memory.
@Singleton(as: ContentFacade)
class ContentRepository implements ContentFacade {
  static const _dir = 'assets/content';

  final AssetBundle _bundle;
  List<CourseModel>? _courses;
  List<VideoModel>? _videos;
  List<MinuteModel>? _minutes;
  List<BookPagesModel>? _bookPages;
  final _lessons = <String, List<LessonModel>>{};

  ContentRepository() : _bundle = rootBundle;

  @visibleForTesting
  ContentRepository.withBundle(this._bundle);

  @override
  Future<Either<dynamic, List<CourseModel>>> courses() async {
    try {
      return right(await _loadCourses());
    } catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<dynamic, List<LessonModel>>> lessons(String courseId) async {
    try {
      final course = (await _loadCourses()).firstWhere((c) => c.id == courseId);
      return right(await _loadLessons(course));
    } catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<dynamic, LessonModel>> lesson(int lessonId) async {
    try {
      // Only the lesson's own course: on the web each file is a download.
      for (final course in await _loadCourses()) {
        if (!course.hasLesson(lessonId)) continue;
        final lessons = await _loadLessons(course);
        return right(lessons.firstWhere((l) => l.id == lessonId));
      }
      return left('Lesson $lessonId not found');
    } catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<dynamic, VideoModel?>> video(int lessonId) async {
    try {
      _videos ??= (await _readList('videos')).map(VideoModel.fromJson).toList();
      return right(_videos!.where((v) => v.lessonId == lessonId).firstOrNull);
    } catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<dynamic, BookPagesModel?>> bookPages(int lessonId) async {
    try {
      final all = _bookPages ??= (await _readList(
        'book_pages',
      )).map(BookPagesModel.fromJson).toList();
      return right(all.where((p) => p.lessonId == lessonId).firstOrNull);
    } catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<dynamic, List<MinuteModel>>> minutes() async {
    try {
      return right(
        _minutes ??= (await _readList(
          'minutes',
        )).map(MinuteModel.fromJson).toList(),
      );
    } catch (e) {
      return left(e);
    }
  }

  Future<List<CourseModel>> _loadCourses() async => _courses ??=
      (await _readList('courses')).map(CourseModel.fromJson).toList();

  Future<List<LessonModel>> _loadLessons(CourseModel course) async =>
      _lessons[course.id] ??= (await _readList(
        course.file,
      )).map(LessonModel.fromJson).toList();

  Future<List<Map<String, dynamic>>> _readList(String name) async {
    final raw = await _bundle.loadString('$_dir/$name.json');
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
  }
}
