//
//  word_card.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  One flashcard in the review deck: a Leitner box 1–8 and the day it is due.
//

class WordCard {
  static const maxBox = 8;

  /// Days until the next review for each box: box 1 = tomorrow … box 8 = four
  /// months, so words known well stop crowding out the new ones.
  static const intervals = {
    1: 1,
    2: 2,
    3: 4,
    4: 7,
    5: 14,
    6: 30,
    7: 60,
    8: 120,
  };

  final String arabic;
  final String meaning;

  /// Uzbek meaning; null for words without one.
  final String? meaningUz;
  final String? image;
  final int lessonId;
  final int box;
  final DateTime due;

  /// When the box last changed, so sync keeps the latest answer; null for
  /// new cards and ones answered before this was saved.
  final DateTime? answeredAt;

  const WordCard({
    required this.arabic,
    required this.meaning,
    this.meaningUz,
    this.image,
    required this.lessonId,
    this.box = 1,
    required this.due,
    this.answeredAt,
  });

  /// Not reviewed yet: counts towards the daily limit of new words.
  bool get isNew => box <= 1 && answeredAt == null;

  /// Even boxes ask the other way round: see the meaning, recall the Arabic.
  bool get meaningFirst => box.isEven;

  bool isDue(DateTime now) => !due.isAfter(now);

  String meaningIn(String lang) =>
      lang == 'uz' ? meaningUz ?? meaning : meaning;

  /// "I knew it" moves the card up one box; "Again" sends it back to box 1, due now.
  WordCard answered({required bool knewIt, required DateTime now}) {
    if (!knewIt) return missed(now);
    final next = (box < 1 ? 1 : box) + 1;
    final newBox = next > maxBox ? maxBox : next;
    final today = DateTime(now.year, now.month, now.day);
    return _copy(
      box: newBox,
      due: today.add(Duration(days: intervals[newBox]!)),
      answeredAt: now,
    );
  }

  /// Wrong answer in a quiz: back to box 1, due now.
  WordCard missed(DateTime now) => _copy(box: 1, due: now, answeredAt: now);

  WordCard withMeaningUz(String? value) =>
      _copy(box: box, due: due, meaningUz: value);

  /// Built in full: null must be able to take a wrong picture away.
  WordCard withImage(String? value) => WordCard(
    arabic: arabic,
    meaning: meaning,
    meaningUz: meaningUz,
    image: value,
    lessonId: lessonId,
    box: box,
    due: due,
    answeredAt: answeredAt,
  );

  WordCard _copy({
    required int box,
    required DateTime due,
    DateTime? answeredAt,
    String? meaningUz,
  }) => WordCard(
    arabic: arabic,
    meaning: meaning,
    meaningUz: meaningUz ?? this.meaningUz,
    image: image,
    lessonId: lessonId,
    box: box,
    due: due,
    answeredAt: answeredAt ?? this.answeredAt,
  );

  Map<String, dynamic> toJson() => {
    'arabic': arabic,
    'meaning': meaning,
    'meaningUz': meaningUz,
    'image': image,
    'lessonId': lessonId,
    'box': box,
    'due': due.millisecondsSinceEpoch,
    if (answeredAt != null) 'answeredAt': answeredAt!.millisecondsSinceEpoch,
  };

  factory WordCard.fromJson(Map json) => WordCard(
    arabic: json['arabic'],
    meaning: json['meaning'],
    meaningUz: json['meaningUz'],
    image: json['image'],
    lessonId: json['lessonId'],
    box: json['box'],
    due: DateTime.fromMillisecondsSinceEpoch(json['due']),
    answeredAt: json['answeredAt'] == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(json['answeredAt']),
  );
}

/// New words shown per day, so opening a few lessons does not flood review.
const newWordsPerDay = 10;

/// Today's review: every due word seen before, and new words up to what is
/// left of the daily limit after [newToday]. The order never depends on the
/// deck's own, which sync changes.
List<WordCard> dueToday(
  Iterable<WordCard> deck, {
  required DateTime now,
  required int newToday,
}) {
  int order(WordCard a, WordCard b) {
    final byDue = a.due.compareTo(b.due);
    if (byDue != 0) return byDue;
    final byLesson = a.lessonId.compareTo(b.lessonId);
    return byLesson != 0 ? byLesson : a.arabic.compareTo(b.arabic);
  }

  final due = deck.where((c) => c.isDue(now)).toList()..sort(order);
  var left = newWordsPerDay - newToday;
  return [
    for (final c in due)
      if (!c.isNew || left-- > 0) c,
  ];
}
