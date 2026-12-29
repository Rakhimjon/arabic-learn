//
//  notebook_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Notebook task: the learner writes on paper, the app shows what to write,
//  reads the dictation and shows the answer to compare with.
//

import 'package:arabic_learn/application/notebook/notebook_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/motion.dart';
import '../tutor/tutor_page.dart' show LinearProgressBar;

class NotebookPage extends StatelessWidget {
  final int lessonId;

  const NotebookPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    return BlocProvider(
      create: (_) => di<NotebookCubit>()..load(lessonId, lang),
      child: BlocBuilder<NotebookCubit, NotebookState>(
        builder: (context, state) => IosPage(
          largeTitle: false,
          title: [
            Words.notebookTask.str,
            if (state.number != null)
              Words.lessonNumber.tr(args: ['${state.number}']),
          ].join(' · '),
          status: state.loadStatus,
          onRetry: () => context.read<NotebookCubit>().load(lessonId, lang),
          slivers: [
            SliverPadding(
              padding: const .all(20),
              sliver: SliverList.list(
                children: [
                  ClipRRect(
                    borderRadius: .circular(2),
                    child: LinearProgressBar(
                      value: state.queue.isEmpty
                          ? 0
                          : state.index / state.queue.length,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SlideSwitcher(
                    child: Container(
                      key: ValueKey(state.index),
                      padding: const .all(20),
                      decoration: BoxDecoration(
                        color: context.appColors.surface,
                        borderRadius: .circular(18),
                      ),
                      child: switch (state.task) {
                        null => WritingFinished(
                          title: Words.notebookFinished.str,
                          missed: state.missed,
                        ),
                        final task => _Task(task: task, step: state.step),
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Task extends StatelessWidget {
  final NotebookTask task;
  final NotebookStep step;

  const _Task({required this.task, required this.step});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final cubit = context.read<NotebookCubit>();
    final dictation = task.part == .dictation;
    // Nothing to read while writing by ear or from memory.
    final hidden = step == .write && task.part != .own;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          switch (step) {
            .look => Words.notebookLook.str,
            .compare => Words.notebookCompare.str,
            .write => switch (task.part) {
              .word => Words.notebookCover.str,
              .dictation => Words.notebookDictation.str,
              .own => Words.notebookOwn.str,
            },
          },
          textAlign: .center,
          style: context.textStyles.secondary,
        ),
        const SizedBox(height: 12),
        if (!hidden) Center(child: ArabicText(task.arabic, size: 40)),
        // The meaning would give the dictation away.
        if (!(hidden && dictation)) ...[
          const SizedBox(height: 6),
          Text(
            task.meaning,
            textAlign: .center,
            style: hidden
                ? context.textStyles.pageTitle
                : context.textStyles.secondary,
          ),
        ],
        if (!hidden || dictation)
          Center(
            child: ListenButton(arabic: task.arabic, size: hidden ? 64 : 30),
          ),
        if (task.sample case final sample?) ...[
          const SizedBox(height: 12),
          Text(
            Words.notebookSample.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          ),
          Center(child: ArabicText(sample, size: 26)),
        ],
        const SizedBox(height: 16),
        switch (step) {
          .look => CupertinoButton.filled(
            onPressed: cubit.cover,
            child: Text(Words.notebookHide.str),
          ),
          .write => CupertinoButton.filled(
            onPressed: cubit.written,
            child: Text(
              task.part == .own ? Words.notebookWrote.str : Words.compare.str,
            ),
          ),
          .compare => Row(
            spacing: 12,
            children: [
              for (final (right, label, color) in [
                (false, Words.wroteWrong.str, c.error),
                (true, Words.wroteRight.str, c.success),
              ])
                Expanded(
                  child: CupertinoButton(
                    color: color.withValues(alpha: 0.14),
                    padding: const .symmetric(vertical: 14, horizontal: 8),
                    onPressed: () => cubit.rate(right: right),
                    child: Text(
                      label,
                      textAlign: .center,
                      style: TextStyle(color: color),
                    ),
                  ),
                ),
            ],
          ),
        },
        if (task.part == .own) ...[
          const SizedBox(height: 12),
          Text(
            Words.notebookAskTutor.str,
            textAlign: .center,
            style: context.textStyles.secondary.copyWith(fontSize: 13),
          ),
        ],
      ],
    );
  }
}

/// End of a writing round, on paper or on the keyboard.
class WritingFinished extends StatelessWidget {
  final String title;

  /// Words written wrong at least once.
  final Set<String> missed;

  const WritingFinished({super.key, required this.title, required this.missed});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: .stretch,
    children: [
      PopIn(
        child: Icon(
          CupertinoIcons.checkmark_circle_fill,
          size: 56,
          color: context.appColors.success,
        ),
      ),
      const SizedBox(height: 12),
      Text(title, textAlign: .center, style: context.textStyles.headline),
      if (missed.isNotEmpty) ...[
        const SizedBox(height: 16),
        Text(
          Words.notebookMissed.str,
          textAlign: .center,
          style: context.textStyles.secondary,
        ),
        for (final word in missed) Center(child: ArabicText(word, size: 30)),
      ],
      const SizedBox(height: 16),
      CupertinoButton.filled(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(Words.done.str),
      ),
    ],
  );
}
