// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => _VideoModel(
  lessonId: (json['lessonID'] as num).toInt(),
  youtubeId: json['youtubeID'] as String,
  title: json['title'] as String,
  teacher: json['teacher'] as String,
);

Map<String, dynamic> _$VideoModelToJson(_VideoModel instance) =>
    <String, dynamic>{
      'lessonID': instance.lessonId,
      'youtubeID': instance.youtubeId,
      'title': instance.title,
      'teacher': instance.teacher,
    };
