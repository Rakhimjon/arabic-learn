part of 'tutor_cubit.dart';

enum TutorStage { checking, notInstalled, downloading, loading, ready, failed }

class TutorMessage {
  final String text;
  final bool isUser;

  const TutorMessage(this.text, {required this.isUser});
}

@freezed
abstract class TutorState with _$TutorState {
  const factory TutorState({
    @Default(TutorStage.checking) TutorStage stage,
    @Default(0) int progress,
    @Default([]) List<TutorMessage> messages,
    @Default(false) bool isAnswering,

    /// Talks only in simple Arabic and reads answers aloud.
    @Default(false) bool arabicOnly,

    /// The last opened lesson, which the tutor practises.
    LessonModel? lesson,
  }) = _TutorState;
}
