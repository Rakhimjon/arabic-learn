part of 'notebook_cubit.dart';

enum NotebookPart {
  /// Copy the word, then write it from memory.
  word,

  /// Write the sentence by ear.
  dictation,

  /// Write a sentence of your own with the word.
  own,
}

/// One line to write. [sample] is a lesson sentence with the word, if any.
typedef NotebookTask = ({
  NotebookPart part,
  String arabic,
  String meaning,
  String? sample,
});

enum NotebookStep { look, write, compare }

@freezed
abstract class NotebookState with _$NotebookState {
  const NotebookState._();

  const factory NotebookState.initial({
    @Default(VarStatus()) VarStatus loadStatus,

    /// Lesson number inside its course.
    int? number,

    /// What to write; a wrong line is added again at the end.
    @Default([]) List<NotebookTask> queue,
    @Default(0) int index,
    @Default(NotebookStep.look) NotebookStep step,

    /// Words written wrong at least once.
    @Default({}) Set<String> missed,
  }) = _Initial;

  NotebookTask? get task => index < queue.length ? queue[index] : null;
}
