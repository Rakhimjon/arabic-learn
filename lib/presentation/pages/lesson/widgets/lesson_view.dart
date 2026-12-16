import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/content/video_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/routes_path.dart';

import '../../../widgets/arabic_text.dart';
import 'phrase_tile.dart';
import 'section_title.dart';
import 'video_card.dart';

class LessonView extends StatelessWidget {
  final LessonModel lesson;
  final VideoModel? video;

  const LessonView({super.key, required this.lesson, this.video});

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
      if (video != null) ...[
        SectionTitle(Words.video.str),
        VideoCard(video: video!),
      ],
      SectionTitle(Words.newWords.str),
      for (final w in lesson.words)
        PhraseTile(arabic: w.arabic, meaning: w.english, image: w.image),
      SectionTitle(Words.examples.str),
      for (final e in lesson.examples)
        PhraseTile(arabic: e.arabic, meaning: e.english),
      if (lesson.quiz.isNotEmpty) ...[
        const SizedBox(height: 24),
        FilledButton.icon(
          icon: const Icon(Icons.quiz_outlined),
          label: Text(Words.startQuiz.str),
          onPressed: () => context.push(RoutesPath.quizOf(lesson.id)),
        ),
      ],
    ],
  );
}
