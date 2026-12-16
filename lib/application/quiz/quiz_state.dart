part of 'quiz_cubit.dart';

@freezed
abstract class QuizState with _$QuizState {
  const QuizState._();

  const factory QuizState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    LessonModel? lesson,
    @Default(0) int index,

    /// Option chosen for the current question; null until the user taps one.
    int? picked,
    @Default(0) int correct,
  }) = _Initial;

  List<QuizQuestionModel> get questions => lesson?.quiz ?? const [];

  bool get isFinished => questions.isNotEmpty && index >= questions.length;

  QuizQuestionModel? get question =>
      isFinished || questions.isEmpty ? null : questions[index];

  int get percent => questions.isEmpty ? 0 : correct * 100 ~/ questions.length;
}
