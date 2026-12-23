// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_pages_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookPagesModel _$BookPagesModelFromJson(Map<String, dynamic> json) =>
    _BookPagesModel(
      lessonId: (json['lessonID'] as num).toInt(),
      book: json['book'] as String,
      text:
          (json['text'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      key:
          (json['key'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      answers:
          (json['answers'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BookPagesModelToJson(_BookPagesModel instance) =>
    <String, dynamic>{
      'lessonID': instance.lessonId,
      'book': instance.book,
      'text': instance.text,
      'key': instance.key,
      'answers': instance.answers,
    };
