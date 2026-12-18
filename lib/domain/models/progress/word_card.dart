//
//  word_card.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  One flashcard in the review deck: a Leitner box 1–5 and the day it is due.
//

class WordCard {
  static const maxBox = 5;

  /// Days until the next review for each box: box 1 = tomorrow … box 5 = two weeks.
  static const intervals = {1: 1, 2: 2, 3: 4, 4: 7, 5: 14};

  final String arabic;
  final String meaning;

  /// Uzbek meaning; null for words without one.
  final String? meaningUz;
  final String? image;
  final int lessonId;
  final int box;
  final DateTime due;

  const WordCard({
    required this.arabic,
    required this.meaning,
    this.meaningUz,
    this.image,
    required this.lessonId,
    this.box = 1,
    required this.due,
  });

  bool isDue(DateTime now) => !due.isAfter(now);

  String meaningIn(String lang) =>
      lang == 'uz' ? meaningUz ?? meaning : meaning;

  /// "I knew it" moves the card up one box; "Again" sends it back to box 1, due now.
  WordCard answered({required bool knewIt, required DateTime now}) {
    if (!knewIt) return _copy(box: 1, due: now);
    final next = (box < 1 ? 1 : box) + 1;
    final newBox = next > maxBox ? maxBox : next;
    final today = DateTime(now.year, now.month, now.day);
    return _copy(
      box: newBox,
      due: today.add(Duration(days: intervals[newBox]!)),
    );
  }

  /// Wrong answer in a quiz: back to box 1, due now.
  WordCard missed(DateTime now) => _copy(box: 1, due: now);

  WordCard withMeaningUz(String? value) =>
      _copy(box: box, due: due, meaningUz: value);

  WordCard _copy({
    required int box,
    required DateTime due,
    String? meaningUz,
  }) => WordCard(
    arabic: arabic,
    meaning: meaning,
    meaningUz: meaningUz ?? this.meaningUz,
    image: image,
    lessonId: lessonId,
    box: box,
    due: due,
  );

  Map<String, dynamic> toJson() => {
    'arabic': arabic,
    'meaning': meaning,
    'meaningUz': meaningUz,
    'image': image,
    'lessonId': lessonId,
    'box': box,
    'due': due.millisecondsSinceEpoch,
  };

  factory WordCard.fromJson(Map json) => WordCard(
    arabic: json['arabic'],
    meaning: json['meaning'],
    meaningUz: json['meaningUz'],
    image: json['image'],
    lessonId: json['lessonId'],
    box: json['box'],
    due: DateTime.fromMillisecondsSinceEpoch(json['due']),
  );
}
