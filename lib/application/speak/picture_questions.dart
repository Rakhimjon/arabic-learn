//
//  picture_questions.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  "Is this a book?" "No, this is a pen." Questions about pictures of words
//  the learner has met. Only هٰذَا and its forms change with the word, so the
//  sentences stay right as long as the gender below is right.
//

import 'dart:math';

import '../../domain/models/progress/word_card.dart';
import 'speak_cubit.dart';

/// Things and animals whose picture shows one clear thing, by gender. People
/// are left out: "Is this a man? No, a doctor" would be wrong.
const masculineThings = {
  'بَيْتٌ', 'بَابٌ', 'مَسْجِدٌ', 'كِتَابٌ', 'قَلَمٌ', 'مِفْتَاحٌ', //
  'مَكْتَبٌ', 'سَرِيرٌ', 'كُرْسِيٌّ', 'نَجْمٌ', 'قَمِيصٌ', 'كَلْبٌ', //
  'قِطٌّ', 'حِمَارٌ', 'حِصَانٌ', 'جَمَلٌ', 'دِيكٌ', 'مِنْدِيلٌ', //
  'حَجَرٌ', 'سُكَّرٌ', 'لَبَنٌ', 'دَفْتَرٌ', 'دُكَّانٌ', 'حَمَّامٌ', //
  'مَاءٌ', 'خُبْزٌ', 'شَايٌ', 'كُوبٌ', 'مَطَارٌ', 'مَطْبَخٌ', //
  'مَطْعَمٌ', 'مَلْعَبٌ', 'فُنْدُقٌ', 'شَارِعٌ', 'جَبَلٌ', 'نَهْرٌ', //
  'بَحْرٌ', 'حَقْلٌ', 'مِنْشَارٌ', 'عُصْفُورٌ', 'أَنْفٌ', 'فَمٌ', //
  'جَيْبٌ',
};
const feminineThings = {
  'بَقَرَةٌ', 'بَطَّةٌ', 'دَجَاجَةٌ', 'بَيْضَةٌ', 'ثَلَّاجَةٌ', //
  'حَافِلَةٌ', 'سَيَّارَةٌ', 'حَدِيقَةٌ', 'حَقِيبَةٌ', 'دَرَّاجَةٌ', //
  'رِسَالَةٌ', 'سَاعَةٌ', 'سَبُّورَةٌ', 'شَجَرَةٌ', 'طَائِرَةٌ', //
  'غَسَّالَةٌ', 'قَرْيَةٌ', 'قَهْوَةٌ', 'مَجَلَّةٌ', 'مَدِينَةٌ', //
  'مَدْرَسَةٌ', 'جَامِعَةٌ', 'مَكْتَبَةٌ', 'مِرْوَحَةٌ', 'مِسْطَرَةٌ', //
  'مِكْنَسَةٌ', 'مِكْوَاةٌ', 'مِلْعَقَةٌ', 'نَافِذَةٌ', 'عَجَلَةٌ', //
  // Feminine without ة.
  'يَدٌ', 'عَيْنٌ', 'أُذُنٌ',
};

/// Questions about the words in [deck], in a random order; empty when too few
/// can be asked about. [lessonId] decides which forms were taught: Madinah 1
/// has ذٰلِكَ in lesson 2, هٰذِهِ in lesson 6 and تِلْكَ in lesson 7.
List<SpeakLine> pictureQuestions(
  List<WordCard> deck,
  int lessonId,
  String lang,
  Random random,
) {
  final cards = [
    for (final c in deck)
      if (c.image != null &&
          (masculineThings.contains(c.arabic) ||
              lessonId >= 6 && feminineThings.contains(c.arabic)))
        c,
  ]..shuffle(random);
  if (cards.length < 4) return const [];
  final farTaught = lessonId > 1 && lessonId != 6 && lessonId < 1000;
  return [
    for (final (i, card) in cards.indexed)
      () {
        final far = farTaught && random.nextBool();
        // Now and then the picture is the thing asked about, so the question
        // has to be understood.
        final same = random.nextInt(4) == 0;
        final asked = same ? card : cards[(i + 1) % cards.length];
        return (
          arabic: '${same ? 'نَعَمْ' : 'لَا'}، ${_thisIs(card, far: far)}.',
          meaning: card.meaningIn(lang),
          isWord: false,
          question: 'أَ${_thisIs(asked, far: far)}؟',
          image: card.image,
        );
      }(),
  ];
}

String _thisIs(WordCard card, {required bool far}) {
  final feminine = feminineThings.contains(card.arabic);
  final pointer = far
      ? (feminine ? 'تِلْكَ' : 'ذٰلِكَ')
      : (feminine ? 'هٰذِهِ' : 'هٰذَا');
  return '$pointer ${card.arabic}';
}
