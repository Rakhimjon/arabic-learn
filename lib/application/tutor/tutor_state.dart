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

/// Role-play: the tutor plays someone, the student has a goal to reach.
/// The texts are for the model; the page shows its own names and goals.
enum TutorScene {
  bookshop(
    role: 'a friendly bookseller in a bookshop',
    goal: 'choose one book, ask its price and buy it',
  ),
  directions(
    role: 'a kind passer-by in the street',
    goal: 'find out where the library is and how to get there',
  ),
  newStudent(
    role: 'a new student from another country, sitting next to them in class',
    goal:
        'ask your name and country, and introduce themselves '
        '(an invented name is fine)',
  ),
  doctor(
    role: 'a doctor in a small clinic',
    goal: 'say what hurts and since when, and understand the advice',
  );

  final String role;
  final String goal;

  const TutorScene({required this.role, required this.goal});
}

@freezed
abstract class TutorState with _$TutorState {
  const TutorState._();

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

    /// The role-play going on; null in a normal chat.
    TutorScene? scene,

    /// The last opened lesson, which the tutor practises.
    LessonModel? lesson,
  }) = _TutorState;

  /// The student is expected to speak Arabic and hears the answers.
  bool get inArabic => arabicOnly || scene != null;
}
