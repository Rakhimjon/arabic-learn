// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minute_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MinuteModel _$MinuteModelFromJson(Map<String, dynamic> json) => _MinuteModel(
  id: (json['id'] as num).toInt(),
  level: (json['level'] as num).toInt(),
  title: json['title'] as String,
  topic: json['topic'] as String,
  topicUz: json['topicUz'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => ExampleModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  quiz: (json['quiz'] as List<dynamic>)
      .map((e) => QuizQuestionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MinuteModelToJson(_MinuteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'title': instance.title,
      'topic': instance.topic,
      'topicUz': instance.topicUz,
      'lines': instance.lines,
      'quiz': instance.quiz,
    };
