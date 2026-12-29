part of 'typing_cubit.dart';

@freezed
abstract class TypingState with _$TypingState {
  const TypingState._();

  const factory TypingState.initial({
    @Default(VarStatus()) VarStatus loadStatus,

    /// Lesson number inside its course.
    int? number,

    /// What to type; a wrong line is added again at the end.
    @Default([]) List<NotebookTask> queue,
    @Default(0) int index,
    @Default('') String typed,

    /// The answer is shown.
    @Default(false) bool checked,

    /// Words typed wrong at least once.
    @Default({}) Set<String> missed,
  }) = _Initial;

  NotebookTask? get task => index < queue.length ? queue[index] : null;

  /// What is wrong in [typed] so far; null when it is right.
  TypingMistake? get mistake =>
      task == null ? null : typingMistake(task!.arabic, typed);
}
