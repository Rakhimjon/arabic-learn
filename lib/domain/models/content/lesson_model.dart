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

    /// Uzbek (Latin) topic and explanation; English is shown when missing.
    String? topicUz,
    String? explanationUz,
    @Default([]) List<WordModel> words,
    @Default([]) List<ExampleModel> examples,

    /// Sentences made of two short ones (see [ExampleModel.parts]).
    @Default([]) List<ExampleModel> joins,
    @Default([]) List<QuizQuestionModel> quiz,
  }) = _LessonModel;

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);

  /// Number inside its course: 201 -> 1, 1003 -> 3.
  int get number => id % 100;

  /// Madinah lessons come with the scanned pages of the book.
  bool get hasBookPages => id < 1000;

  String topicIn(String lang) => lang == 'uz' ? topicUz ?? topic : topic;

  String explanationIn(String lang) =>
      lang == 'uz' ? explanationUz ?? explanation : explanation;
}

@freezed
abstract class WordModel with _$WordModel {
  const factory WordModel({
    required String arabic,
    required String english,
    String? uzbek,

    /// Plural in Arabic, e.g. بُيُوتٌ for بَيْتٌ; null when not given.
    String? plural,

    /// Picture in assets/images/words, without ".svg"; null when none.
    String? image,
  }) = _WordModel;

  const WordModel._();

  String meaningIn(String lang) => lang == 'uz' ? uzbek ?? english : english;

  factory WordModel.fromJson(Map<String, dynamic> json) =>
      _$WordModelFromJson(json);
}

@freezed
abstract class ExampleModel with _$ExampleModel {
  const factory ExampleModel({
    required String arabic,
    required String english,
    String? uzbek,

    /// The two sentences that [arabic] joins; empty for a plain example.
    @Default([]) List<String> parts,
  }) = _ExampleModel;

  const ExampleModel._();

  String meaningIn(String lang) => lang == 'uz' ? uzbek ?? english : english;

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

    /// Uzbek question and options. In Uzbek the question is asked only when
    /// questionUz is set; options fall back to [options] (often Arabic).
    String? questionUz,
    List<String>? optionsUz,
  }) = _QuizQuestionModel;

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionModelFromJson(json);
}
