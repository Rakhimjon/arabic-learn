import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:flutter/material.dart';

import '../../../widgets/arabic_text.dart';
import 'phrase_tile.dart';
import 'section_title.dart';

class LessonView extends StatelessWidget {
  final LessonModel lesson;

  const LessonView({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const .all(16),
    children: [
      ArabicText(lesson.title, size: 34),
      Text(lesson.topic, style: context.textStyles.pageTitle),
      SectionTitle(Words.explanation.str),
      // Explanation mixes English and Arabic: Flutter's bidi algorithm keeps
      // each Arabic run right to left inside the left-to-right paragraph.
      Text(lesson.explanation, style: context.textStyles.body),
      SectionTitle(Words.newWords.str),
      for (final w in lesson.words)
        PhraseTile(arabic: w.arabic, meaning: w.english),
      SectionTitle(Words.examples.str),
      for (final e in lesson.examples)
        PhraseTile(arabic: e.arabic, meaning: e.english),
    ],
  );
}
