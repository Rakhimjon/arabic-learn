part of 'tutor_cubit.dart';

enum TutorStage { checking, notInstalled, downloading, loading, ready, failed }

class TutorMessage {
  final String text;
  final bool isUser;

  /// Set instead of [text] when there is no answer.
  final TutorNotice? notice;

  const TutorMessage(this.text, {required this.isUser}) : notice = null;

  const TutorMessage.notice(this.notice) : text = '', isUser = false;
}

/// Why the online tutor gave no answer.
enum TutorNotice { noAnswer, dailyLimit }

@freezed
abstract class TutorState with _$TutorState {
  const factory TutorState({
    @Default(TutorStage.checking) TutorStage stage,
    @Default(0) int progress,
    @Default([]) List<TutorMessage> messages,
    @Default(false) bool isAnswering,

    /// Gemini answers over the internet; else Gemma on this device.
    @Default(false) bool online,

    /// Gemma is on this device.
    @Default(false) bool offlineInstalled,

    /// Talks only in simple Arabic and reads answers aloud.
    @Default(false) bool arabicOnly,

    /// The last opened lesson, which the tutor practises.
    LessonModel? lesson,
  }) = _TutorState;
}
