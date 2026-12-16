import 'package:arabic_learn/application/lesson/lesson_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../routes/routes_path.dart';
import '../../widgets/ios_page.dart';
import 'widgets/phrase_tile.dart';

class LessonPage extends StatelessWidget {
  final int lessonId;

  const LessonPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<LessonCubit>()..load(lessonId),
    child: BlocBuilder<LessonCubit, LessonState>(
      builder: (context, state) {
        final lesson = state.lesson;
        return IosPage(
          largeTitle: false,
          title: lesson == null
              ? ''
              : Words.lessonNumber.tr(args: ['${lesson.number}']),
          status: state.loadStatus,
          onRetry: () => context.read<LessonCubit>().load(lessonId),
          slivers: [
            if (lesson != null)
              SliverList.list(
                children: [
                  _Header(lesson: lesson),
                  _Practice(state: state),
                  CupertinoListSection.insetGrouped(
                    header: SectionHeader(Words.newWords.str),
                    children: [
                      for (final w in lesson.words)
                        PhraseTile(
                          arabic: w.arabic,
                          meaning: w.english,
                          image: w.image,
                        ),
                    ],
                  ),
                  CupertinoListSection.insetGrouped(
                    header: SectionHeader(Words.examples.str),
                    children: [
                      for (final e in lesson.examples)
                        PhraseTile(arabic: e.arabic, meaning: e.english),
                    ],
                  ),
                ],
              ),
          ],
        );
      },
    ),
  );
}

/// Big Arabic title, topic and the explanation.
class _Header extends StatelessWidget {
  final LessonModel lesson;

  const _Header({required this.lesson});

  @override
  Widget build(BuildContext context) => CupertinoListSection.insetGrouped(
    children: [
      Padding(
        padding: const .fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Directionality(
              textDirection: .rtl,
              child: Text(
                lesson.title,
                textAlign: .center,
                style: context.textStyles.arabic(size: 40),
              ),
            ),
            Text(
              lesson.topic,
              textAlign: .center,
              style: context.textStyles.headline,
            ),
            const SizedBox(height: 12),
            // Explanation mixes English and Arabic: Flutter's bidi algorithm
            // keeps each Arabic run right to left inside the paragraph.
            Text(lesson.explanation, style: context.textStyles.body),
          ],
        ),
      ),
    ],
  );
}

/// Video and quiz, as in the iOS app's Practice section.
class _Practice extends StatelessWidget {
  final LessonState state;

  const _Practice({required this.state});

  @override
  Widget build(BuildContext context) {
    final lesson = state.lesson!;
    final video = state.video;
    return CupertinoListSection.insetGrouped(
      header: SectionHeader(Words.practice.str),
      children: [
        if (video != null)
          CupertinoListTile(
            leading: const Icon(CupertinoIcons.play_rectangle_fill),
            title: Text(Words.watchVideo.str),
            subtitle: Text(video.teacher),
            trailing: const CupertinoListTileChevron(),
            onTap: () => launchUrl(video.watchUrl),
          ),
        if (lesson.quiz.isNotEmpty)
          CupertinoListTile(
            leading: const Icon(CupertinoIcons.checkmark_seal_fill),
            title: Text(Words.startQuiz.str),
            additionalInfo: state.bestScore == null
                ? null
                : Text(Words.bestScore.tr(args: ['${state.bestScore}'])),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.quizOf(lesson.id)),
          ),
      ],
    );
  }
}
