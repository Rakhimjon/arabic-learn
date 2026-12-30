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
import '../../widgets/motion.dart';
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
                  _Steps(step: state.step),
                  SlideSwitcher(
                    child: KeyedSubtree(
                      key: ValueKey(state.step),
                      child: switch (state.step) {
                        0 => _WordsStep(lesson: lesson),
                        1 => _ExplanationStep(lesson: lesson),
                        2 => _ExamplesStep(lesson: lesson),
                        _ => _Practice(state: state),
                      },
                    ),
                  ),
                  if (state.step < LessonCubit.steps - 1)
                    _NextButton(step: state.step),
                  const SizedBox(height: 24),
                ],
              ),
          ],
        );
      },
    ),
  );
}

/// Words, explanation, examples, practice: one step at a time, so a lesson
/// is short screens instead of one long page. The step is remembered.
class _Steps extends StatelessWidget {
  final int step;

  const _Steps({required this.step});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(16, 4, 16, 0),
    // One size for every text setting, as on iOS; a long name shrinks to fit.
    child: MediaQuery.withNoTextScaling(
      child: CupertinoSlidingSegmentedControl<int>(
        groupValue: step,
        onValueChanged: (v) => _go(context, v!),
        children: {
          for (final (i, key) in [
            Words.newWords,
            Words.explanation,
            Words.examples,
            Words.practice,
          ].indexed)
            i: Padding(
              padding: const .symmetric(horizontal: 2, vertical: 6),
              child: FittedBox(
                fit: .scaleDown,
                child: Text(key.str, style: const TextStyle(fontSize: 13)),
              ),
            ),
        },
      ),
    ),
  );
}

/// Opens [step] and scrolls back to the top of the lesson.
void _go(BuildContext context, int step) {
  context.read<LessonCubit>().setStep(step);
  final position = Scrollable.maybeOf(context)?.position;
  if (position != null && position.pixels > 0) position.jumpTo(0);
}

class _NextButton extends StatelessWidget {
  final int step;

  const _NextButton({required this.step});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(20, 8, 20, 0),
    child: CupertinoButton.filled(
      onPressed: () => _go(context, step + 1),
      child: Text(
        step == LessonCubit.steps - 2 ? Words.finishLesson.str : Words.next.str,
      ),
    ),
  );
}

class _WordsStep extends StatelessWidget {
  final LessonModel lesson;

  const _WordsStep({required this.lesson});

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    return CupertinoListSection.insetGrouped(
      header: SectionHeader(Words.newWords.str),
      children: [
        for (final w in lesson.words)
          PhraseTile(
            arabic: w.arabic,
            meaning: w.meaningIn(lang),
            plural: w.plural,
            image: w.image,
          ),
      ],
    );
  }
}

class _ExplanationStep extends StatelessWidget {
  final LessonModel lesson;

  const _ExplanationStep({required this.lesson});

  @override
  Widget build(BuildContext context) => CupertinoListSection.insetGrouped(
    header: SectionHeader(Words.explanation.str),
    children: [
      Padding(
        padding: const .fromLTRB(20, 14, 20, 16),
        // Explanation mixes Latin and Arabic: Flutter's bidi algorithm
        // keeps each Arabic run right to left inside the paragraph. A left to
        // right mark after Latin punctuation stops two Arabic runs from
        // joining, which would swap the end of a sentence with the next one.
        child: Text(
          lesson
              .explanationIn(context.locale.languageCode)
              .replaceAllMapped(
                RegExp(r'[\u0600-\u06FF][.,:;]'),
                (m) => '${m[0]}\u200E',
              ),
          style: context.textStyles.body.copyWith(height: 1.5),
        ),
      ),
    ],
  );
}

class _ExamplesStep extends StatelessWidget {
  final LessonModel lesson;

  const _ExamplesStep({required this.lesson});

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    return CupertinoListSection.insetGrouped(
      header: SectionHeader(Words.examples.str),
      children: [
        for (final e in lesson.examples)
          PhraseTile(arabic: e.arabic, meaning: e.meaningIn(lang)),
      ],
    );
  }
}

/// Big Arabic title and the topic.
class _Header extends StatelessWidget {
  final LessonModel lesson;

  const _Header({required this.lesson});

  @override
  Widget build(BuildContext context) => CupertinoListSection.insetGrouped(
    children: [
      Padding(
        padding: const .fromLTRB(20, 12, 20, 14),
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
              lesson.topicIn(context.locale.languageCode),
              textAlign: .center,
              style: context.textStyles.headline,
            ),
          ],
        ),
      ),
      if (lesson.hasBookPages)
        // Its own element for a screen reader, apart from the title above.
        Semantics(
          container: true,
          child: CupertinoListTile(
            leading: const Icon(CupertinoIcons.book),
            title: Text(Words.bookPages.str, maxLines: 3),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.bookOf(lesson.id)),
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
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
            leading: const Icon(CupertinoIcons.play_rectangle_fill),
            title: Text(Words.watchVideo.str, maxLines: 3),
            subtitle: Text(video.teacher),
            trailing: const CupertinoListTileChevron(),
            onTap: () => launchUrl(video.watchUrl),
          ),
        if (lesson.quiz.isNotEmpty || lesson.words.length >= 2)
          CupertinoListTile(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
            leading: const Icon(CupertinoIcons.checkmark_seal_fill),
            title: Text(Words.startQuiz.str, maxLines: 3),
            subtitle: state.bestScore == null
                ? null
                : Text(Words.bestScore.tr(args: ['${state.bestScore}'])),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.quizOf(lesson.id)),
          ),
        if (lesson.words.length >= 2)
          CupertinoListTile(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
            leading: const Icon(CupertinoIcons.ear),
            title: Text(Words.listeningPractice.str, maxLines: 3),
            subtitle: Text(Words.listeningPracticeDesc.str, maxLines: 3),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.listenOf(lesson.id)),
          ),
        if (lesson.words.isNotEmpty)
          CupertinoListTile(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
            leading: const Icon(CupertinoIcons.pencil_outline),
            title: Text(Words.notebookTask.str, maxLines: 3),
            subtitle: Text(Words.notebookTaskDesc.str, maxLines: 3),
            additionalInfo: state.notebookTimes == 0
                ? null
                : Text(
                    Words.notebookTimes.tr(args: ['${state.notebookTimes}']),
                  ),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.notebookOf(lesson.id)),
          ),
        if (lesson.words.isNotEmpty)
          CupertinoListTile(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 14, 6),
            leading: const Icon(CupertinoIcons.keyboard),
            title: Text(Words.typingTask.str, maxLines: 3),
            subtitle: Text(Words.typingTaskDesc.str, maxLines: 3),
            additionalInfo: state.typingTimes == 0
                ? null
                : Text(Words.notebookTimes.tr(args: ['${state.typingTimes}'])),
            trailing: const CupertinoListTileChevron(),
            onTap: () => context.push(RoutesPath.typingOf(lesson.id)),
          ),
      ],
    );
  }
}
