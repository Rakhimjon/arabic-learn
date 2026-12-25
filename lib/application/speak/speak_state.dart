part of 'speak_cubit.dart';

/// One thing to say. Only words have a card in the review deck.
typedef SpeakLine = ({String arabic, String meaning, bool isWord});

enum SpeakMode {
  /// Listen without the text, read along, then say it from memory.
  byEar,

  /// Only the meaning is shown: say it in Arabic.
  fromMeaning,
}

enum SpeakStep { listen, read, say, rate }

enum SpeakRating { hard, ok, easy }

@freezed
abstract class SpeakState with _$SpeakState {
  const SpeakState._();

  const factory SpeakState.initial({
    @Default(VarStatus()) VarStatus loadStatus,

    /// Lesson number inside its course.
    int? number,
    @Default(SpeakMode.byEar) SpeakMode mode,

    /// This round's lines; one rated hard is added again at the end.
    @Default([]) List<SpeakLine> queue,
    @Default(0) int index,
    @Default(SpeakStep.listen) SpeakStep step,

    /// Share of the words heard, 0 to 1; null when the mic was not used.
    double? match,
  }) = _Initial;

  SpeakLine? get line => index < queue.length ? queue[index] : null;

  /// Different lines in this round, repeats not counted.
  int get lineCount => queue.toSet().length;
}
