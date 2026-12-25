// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonModel _$LessonModelFromJson(Map<String, dynamic> json) => _LessonModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  topic: json['topic'] as String,
  explanation: json['explanation'] as String,
  topicUz: json['topicUz'] as String?,
  explanationUz: json['explanationUz'] as String?,
  words:
      (json['words'] as List<dynamic>?)
          ?.map((e) => WordModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  examples:
      (json['examples'] as List<dynamic>?)
          ?.map((e) => ExampleModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  joins:
      (json['joins'] as List<dynamic>?)
          ?.map((e) => ExampleModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  quiz:
      (json['quiz'] as List<dynamic>?)
          ?.map((e) => QuizQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$LessonModelToJson(_LessonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'topic': instance.topic,
      'explanation': instance.explanation,
      'topicUz': instance.topicUz,
      'explanationUz': instance.explanationUz,
      'words': instance.words,
      'examples': instance.examples,
      'joins': instance.joins,
      'quiz': instance.quiz,
    };

_WordModel _$WordModelFromJson(Map<String, dynamic> json) => _WordModel(
  arabic: json['arabic'] as String,
  english: json['english'] as String,
  uzbek: json['uzbek'] as String?,
  plural: json['plural'] as String?,
  image: json['image'] as String?,
);

Map<String, dynamic> _$WordModelToJson(_WordModel instance) =>
    <String, dynamic>{
      'arabic': instance.arabic,
      'english': instance.english,
      'uzbek': instance.uzbek,
      'plural': instance.plural,
      'image': instance.image,
    };

_ExampleModel _$ExampleModelFromJson(Map<String, dynamic> json) =>
    _ExampleModel(
      arabic: json['arabic'] as String,
      english: json['english'] as String,
      uzbek: json['uzbek'] as String?,
      parts:
          (json['parts'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );

Map<String, dynamic> _$ExampleModelToJson(_ExampleModel instance) =>
    <String, dynamic>{
      'arabic': instance.arabic,
      'english': instance.english,
      'uzbek': instance.uzbek,
      'parts': instance.parts,
    };

_QuizQuestionModel _$QuizQuestionModelFromJson(Map<String, dynamic> json) =>
    _QuizQuestionModel(
      question: json['question'] as String,
      arabic: json['arabic'] as String?,
      options: (json['options'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      answerIndex: (json['answerIndex'] as num).toInt(),
      questionUz: json['questionUz'] as String?,
      optionsUz: (json['optionsUz'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuizQuestionModelToJson(_QuizQuestionModel instance) =>
    <String, dynamic>{
      'question': instance.question,
      'arabic': instance.arabic,
      'options': instance.options,
      'answerIndex': instance.answerIndex,
      'questionUz': instance.questionUz,
      'optionsUz': instance.optionsUz,
    };
