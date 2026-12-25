part of 'quiz_cubit.dart';

enum ExerciseKind {
  /// Arabic shown, pick its meaning.
  meaning,

  /// Meaning shown, pick the Arabic.
  arabic,

  /// Only the sound, pick the Arabic.
  listen,

  /// Only the sound, pick the picture (options are picture names).
  picture,

  /// A picture (prompt is its name), pick the Arabic word.
  look,

  /// Grammar question from the lesson JSON.
  question,

  /// Put the words of a sentence in order.
  build,

  /// Say the Arabic aloud; speech recognition checks it.
  speak,

  /// Write the Arabic on screen or in a notebook, then check yourself.
  write;

  /// Answered right or wrong as a whole, not by picking an option.
  bool get selfMarked => this == build || this == speak || this == write;
}

class Exercise {
  final ExerciseKind kind;

  /// Question text (question kind) or the meaning to show (arabic, build).
  final String prompt;

  /// Arabic to show or play; for build, the right sentence.
  final String? arabic;
  final List<String> options;
  final int answerIndex;

  /// Shuffled words of the sentence (build kind).
  final List<String> tiles;

  /// Two sentences to join into [arabic] (build kind); empty otherwise.
  final List<String> parts;

  const Exercise({
    required this.kind,
    this.prompt = '',
    this.arabic,
    this.options = const [],
    this.answerIndex = 0,
    this.tiles = const [],
    this.parts = const [],
  });

  String get answer =>
      kind.selfMarked || kind == .picture ? arabic! : options[answerIndex];
}

@freezed
abstract class QuizState with _$QuizState {
  const QuizState._();

  const factory QuizState.initial({
    @Default(VarStatus()) VarStatus loadStatus,
    LessonModel? lesson,

    /// Arabic-only listening practice instead of the lesson quiz.
    @Default(false) bool listening,
    @Default([]) List<Exercise> questions,
    @Default(0) int index,

    /// Option chosen for the current question; null until the user answers.
    /// For build, speak and write: 0 = right, 1 = wrong.
    int? picked,

    /// Tile indexes placed so far (build questions).
    @Default([]) List<int> built,
    @Default(0) int correct,

    /// Words answered wrong; they go back into today's review.
    @Default({}) Set<String> missed,
  }) = _Initial;

  bool get isFinished => questions.isNotEmpty && index >= questions.length;

  Exercise? get question =>
      isFinished || questions.isEmpty ? null : questions[index];

  bool get isRight =>
      picked != null &&
      (question!.kind.selfMarked
          ? picked == 0
          : picked == question!.answerIndex);

  int get percent => questions.isEmpty ? 0 : correct * 100 ~/ questions.length;
}
