// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => _CourseModel(
  id: json['id'] as String,
  title: json['title'] as String,
  arabicTitle: json['arabicTitle'] as String,
  subtitle: json['subtitle'] as String,
  subtitleUz: json['subtitleUz'] as String?,
  file: json['file'] as String,
  firstId: (json['firstId'] as num).toInt(),
  lessonCount: (json['lessonCount'] as num).toInt(),
);

Map<String, dynamic> _$CourseModelToJson(_CourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'arabicTitle': instance.arabicTitle,
      'subtitle': instance.subtitle,
      'subtitleUz': instance.subtitleUz,
      'file': instance.file,
      'firstId': instance.firstId,
      'lessonCount': instance.lessonCount,
    };
