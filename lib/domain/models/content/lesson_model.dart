import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_model.freezed.dart';
part 'lesson_model.g.dart';

@freezed
abstract class LessonModel with _$LessonModel {
  const LessonModel._();

  const factory LessonModel({
    /// Madinah N: N*100+1.., Bayna Yadayk N: N*1000+1..
    required int id,

    /// Arabic title, e.g. هٰذَا
    required String title,

    /// English topic, e.g. "This is…"
    required String topic,
    required String explanation,
    @Default([]) List<WordModel> words,
    @Default([]) List<ExampleModel> examples,
    @Default([]) List<QuizQuestionModel> quiz,
  }) = _LessonModel;

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);

  /// Number inside its course: 201 -> 1, 1003 -> 3.
  int get number => id % 100;
}

@freezed
abstract class WordModel with _$WordModel {
  const factory WordModel({
    required String arabic,
    required String english,

    /// Picture in assets/images/words, without ".svg"; null when none.
    String? image,
  }) = _WordModel;

  factory WordModel.fromJson(Map<String, dynamic> json) =>
      _$WordModelFromJson(json);
}

@freezed
abstract class ExampleModel with _$ExampleModel {
  const factory ExampleModel({
    required String arabic,
    required String english,
  }) = _ExampleModel;

  factory ExampleModel.fromJson(Map<String, dynamic> json) =>
      _$ExampleModelFromJson(json);
}

@freezed
abstract class QuizQuestionModel with _$QuizQuestionModel {
  const factory QuizQuestionModel({
    required String question,
    String? arabic,
    required List<String> options,
    required int answerIndex,
  }) = _QuizQuestionModel;

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionModelFromJson(json);
}
