import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_model.freezed.dart';
part 'course_model.g.dart';

@freezed
abstract class CourseModel with _$CourseModel {
  const CourseModel._();

  const factory CourseModel({
    required String id,
    required String title,
    required String arabicTitle,
    required String subtitle,
    String? subtitleUz,

    /// Lesson file name in assets/content, without ".json".
    required String file,

    /// Lesson ids run from [firstId] without gaps, so progress can be counted
    /// without downloading the lesson files.
    required int firstId,
    required int lessonCount,
  }) = _CourseModel;

  bool hasLesson(int id) => id >= firstId && id < firstId + lessonCount;

  Iterable<int> get lessonIds =>
      Iterable.generate(lessonCount, (i) => firstId + i);

  String subtitleIn(String lang) =>
      lang == 'uz' ? subtitleUz ?? subtitle : subtitle;

  factory CourseModel.fromJson(Map<String, dynamic> json) =>
      _$CourseModelFromJson(json);
}
