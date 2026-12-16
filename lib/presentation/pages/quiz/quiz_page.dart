//
//  quiz_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  A lesson's quiz: one question at a time, then the result.
//

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/arabic_text.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/status_view.dart';

class QuizPage extends StatelessWidget {
  final int lessonId;

  const QuizPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<QuizCubit>()..load(lessonId),
    child: BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text(Words.quiz.str),
          bottom: state.questions.isEmpty
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(4),
                  child: LinearProgressIndicator(
                    value: state.index / state.questions.length,
                  ),
                ),
        ),
        body: StatusView(
          status: state.loadStatus,
          onRetry: () => context.read<QuizCubit>().load(lessonId),
          builder: (_) => state.isFinished
              ? _Result(state: state)
              : _Question(state: state),
        ),
      ),
    ),
  );
}

class _Question extends StatelessWidget {
  final QuizState state;

  const _Question({required this.state});

  @override
  Widget build(BuildContext context) {
    final q = state.question!;
    final cubit = context.read<QuizCubit>();
    final last = state.index == state.questions.length - 1;
    return ListView(
      padding: const .all(16),
      children: [
        Text(
          Words.questionOf.tr(
            args: ['${state.index + 1}', '${state.questions.length}'],
          ),
          style: context.textStyles.secondary,
        ),
        const SizedBox(height: 8),
        Text(q.question, style: context.textStyles.pageTitle),
        if (q.arabic != null)
          Padding(
            padding: const .symmetric(vertical: 16),
            child: Row(
              children: [
                ListenButton(arabic: q.arabic!),
                Expanded(child: ArabicText(q.arabic!, size: 36)),
              ],
            ),
          ),
        const SizedBox(height: 8),
        for (var i = 0; i < q.options.length; i++)
          _Option(
            text: q.options[i],
            color: _color(context, i, q.answerIndex),
            onTap: () => cubit.answer(i),
          ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: state.picked == null ? null : cubit.next,
          child: Text(last ? Words.finish.str : Words.next.str),
        ),
      ],
    );
  }

  /// After an answer: the right option turns green, a wrong pick red.
  Color? _color(BuildContext context, int i, int answer) {
    if (state.picked == null) return null;
    if (i == answer) return context.appColors.success;
    if (i == state.picked) return context.appColors.error;
    return null;
  }
}

class _Option extends StatelessWidget {
  final String text;
  final Color? color;
  final VoidCallback onTap;

  const _Option({required this.text, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Options can be Arabic or a meaning; Arabic gets the Naskh font.
    final isArabic = RegExp(r'[؀-ۿ]').hasMatch(text);
    return Padding(
      padding: const .symmetric(vertical: 6),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: const .symmetric(horizontal: 16, vertical: 14),
          alignment: isArabic ? .centerRight : .centerLeft,
          backgroundColor: color?.withValues(alpha: 0.15),
          side: BorderSide(
            color: color ?? context.appColors.border,
            width: color == null ? 1 : 2,
          ),
        ),
        onPressed: onTap,
        child: isArabic
            ? ArabicText(text, size: 24)
            : Text(text, style: context.textStyles.body),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  final QuizState state;

  const _Result({required this.state});

  @override
  Widget build(BuildContext context) {
    final stars = Progress.stars(state.percent);
    final passed = Progress.passed(state.percent);
    return Center(
      child: Padding(
        padding: const .all(24),
        child: Column(
          mainAxisSize: .min,
          children: [
            Row(
              mainAxisSize: .min,
              children: [
                for (var i = 0; i < 3; i++)
                  Icon(
                    i < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 56,
                    color: i < stars
                        ? Colors.amber
                        : context.appColors.disabled,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '${state.percent}%',
              style: context.textStyles.pageTitle.copyWith(fontSize: 40),
            ),
            Text(
              Words.correctOf.tr(
                args: ['${state.correct}', '${state.questions.length}'],
              ),
              style: context.textStyles.secondary,
            ),
            const SizedBox(height: 16),
            Text(
              passed
                  ? Words.passed.str
                  : Words.notPassed.tr(args: ['${Progress.passPercent}']),
              textAlign: .center,
              style: context.textStyles.body,
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: context.read<QuizCubit>().restart,
              child: Text(Words.retry.str),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: context.pop,
              child: Text(Words.backToLesson.str),
            ),
          ],
        ),
      ),
    );
  }
}
