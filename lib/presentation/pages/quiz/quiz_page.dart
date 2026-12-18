//
//  quiz_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  A lesson's practice, shown as a full screen sheet: one exercise at a
//  time (pick, listen, build the sentence, say, write), then the result.
//

import 'package:arabic_learn/application/quiz/quiz_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show LinearProgressIndicator;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/motion.dart';
import 'widgets/speak_write.dart';

final _arabic = RegExp(r'[؀-ۿ]');

class QuizPage extends StatelessWidget {
  final int lessonId;

  const QuizPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<QuizCubit>()..load(lessonId, context.locale.languageCode),
    child: BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) => IosPage(
        largeTitle: false,
        title: state.lesson == null
            ? Words.quiz.str
            : '${Words.quiz.str} · ${Words.lessonNumber.tr(args: ['${state.lesson!.number}'])}',
        leading: CupertinoButton(
          padding: .zero,
          onPressed: context.pop,
          child: Text(Words.close.str),
        ),
        status: state.loadStatus,
        onRetry: () => context.read<QuizCubit>().load(
          lessonId,
          context.locale.languageCode,
        ),
        slivers: [
          SliverPadding(
            padding: const .all(20),
            sliver: SliverToBoxAdapter(
              child: SlideSwitcher(
                child: state.isFinished
                    ? _Result(key: const ValueKey('result'), state: state)
                    : state.question == null
                    ? const SizedBox()
                    : _Question(key: ValueKey(state.index), state: state),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Question extends StatelessWidget {
  final QuizState state;

  const _Question({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final q = state.question!;
    final cubit = context.read<QuizCubit>();
    final last = state.index == state.questions.length - 1;
    final picked = state.picked;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          Words.questionOf.tr(
            args: ['${state.index + 1}', '${state.questions.length}'],
          ),
          style: context.textStyles.secondary,
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: .circular(2),
          child: LinearProgressIndicator(
            value:
                (state.index + (picked == null ? 0 : 1)) /
                state.questions.length,
            minHeight: 4,
            color: context.appColors.primary,
            backgroundColor: context.appColors.surfaceSelected,
          ),
        ),
        const SizedBox(height: 20),
        Text(switch (q.kind) {
          .meaning => Words.whatMeans.str,
          .arabic => Words.howSay.tr(args: [q.prompt]),
          .listen => Words.listenPick.str,
          .build => Words.buildSentence.str,
          .speak => Words.sayAloud.str,
          .write => Words.writeWord.str,
          .question => q.prompt,
        }, style: context.textStyles.pageTitle.copyWith(fontSize: 22)),
        if (q.kind.selfMarked)
          Padding(
            padding: const .only(top: 6),
            child: Text(q.prompt, style: context.textStyles.secondary),
          ),
        if (q.kind == .listen)
          Padding(
            padding: const .symmetric(vertical: 16),
            child: Center(child: ListenButton(arabic: q.arabic!, size: 56)),
          )
        else if (q.arabic != null &&
            q.kind != .arabic &&
            q.kind != .build &&
            q.kind != .write)
          Padding(
            padding: const .symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: .center,
              children: [
                ListenButton(arabic: q.arabic!, size: 28),
                Flexible(child: ArabicText(q.arabic!, size: 40)),
              ],
            ),
          ),
        const SizedBox(height: 8),
        if (q.kind == .build)
          _Builder(state: state)
        else if (q.kind == .speak)
          Speaker(
            key: ValueKey(state.index),
            target: q.arabic!,
            done: picked != null,
            onHeard: (match) => cubit.mark(match >= passMatch),
            onSkip: cubit.skip,
          )
        else if (q.kind == .write)
          Writer(key: ValueKey(state.index), exercise: q, done: picked != null)
        else
          for (var i = 0; i < q.options.length; i++)
            _Option(
              text: q.options[i],
              state: picked == null
                  ? _OptionState.idle
                  : i == q.answerIndex
                  ? _OptionState.right
                  : i == picked
                  ? _OptionState.wrong
                  : _OptionState.idle,
              onTap: () => cubit.answer(i),
            ),
        if (picked != null) ...[
          const SizedBox(height: 12),
          Shake(
            active: !state.isRight,
            child: PopIn(
              child: _Feedback(correct: state.isRight, answer: q.answer),
            ),
          ),
          const SizedBox(height: 20),
          CupertinoButton.filled(
            onPressed: cubit.next,
            child: Text(last ? Words.seeScore.str : Words.next.str),
          ),
        ],
      ],
    );
  }
}

enum _OptionState { idle, right, wrong }

/// Sentence builder: tap a word below to place it, tap a placed word to
/// take it back, then Check.
class _Builder extends StatelessWidget {
  final QuizState state;

  const _Builder({required this.state});

  @override
  Widget build(BuildContext context) {
    final q = state.question!;
    final cubit = context.read<QuizCubit>();
    final colors = context.appColors;
    final done = state.picked != null;
    final lineColor = !done
        ? colors.surfaceSelected
        : state.isRight
        ? colors.success
        : colors.error;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          padding: const .all(8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: lineColor, width: 2)),
          ),
          child: Directionality(
            textDirection: .rtl,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var p = 0; p < state.built.length; p++)
                  _Tile(
                    text: q.tiles[state.built[p]],
                    onTap: () => cubit.removeTile(p),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Directionality(
          textDirection: .rtl,
          child: Wrap(
            alignment: .center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < q.tiles.length; i++)
                Opacity(
                  opacity: state.built.contains(i) ? 0.25 : 1,
                  child: _Tile(text: q.tiles[i], onTap: () => cubit.addTile(i)),
                ),
            ],
          ),
        ),
        if (!done) ...[
          const SizedBox(height: 24),
          CupertinoButton.filled(
            onPressed: state.built.length == q.tiles.length
                ? cubit.check
                : null,
            child: Text(Words.check.str),
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _Tile({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: const .symmetric(horizontal: 14, vertical: 6),
    minimumSize: const Size(44, 44),
    color: context.appColors.primary.withValues(alpha: 0.14),
    borderRadius: .circular(10),
    onPressed: onTap,
    child: ArabicText(text, size: 24),
  );
}

/// iOS bordered button: tinted fill, green check or red cross after answering.
class _Option extends StatelessWidget {
  final String text;
  final _OptionState state;
  final VoidCallback onTap;

  const _Option({required this.text, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tint = switch (state) {
      _OptionState.right => colors.success,
      _OptionState.wrong => colors.error,
      _OptionState.idle => colors.primary,
    };
    final isArabic = _arabic.hasMatch(text);
    return Padding(
      padding: const .symmetric(vertical: 5),
      child: CupertinoButton(
        padding: const .symmetric(horizontal: 16, vertical: 12),
        color: tint.withValues(alpha: 0.14),
        borderRadius: .circular(12),
        onPressed: onTap,
        child: Row(
          children: [
            Expanded(
              child: isArabic
                  ? ArabicText(text, size: 24)
                  : Text(
                      text,
                      style: context.textStyles.body.copyWith(color: tint),
                    ),
            ),
            if (state != _OptionState.idle) ...[
              const SizedBox(width: 8),
              Icon(
                state == _OptionState.right
                    ? CupertinoIcons.checkmark_circle_fill
                    : CupertinoIcons.xmark_circle_fill,
                color: tint,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Feedback extends StatelessWidget {
  final bool correct;
  final String answer;

  const _Feedback({required this.correct, required this.answer});

  @override
  Widget build(BuildContext context) {
    final color = correct
        ? context.appColors.success
        : CupertinoColors.systemOrange.resolveFrom(context);
    return Row(
      children: [
        Icon(
          correct
              ? CupertinoIcons.checkmark_circle_fill
              : CupertinoIcons.lightbulb_fill,
          color: color,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            correct
                ? Words.correct.str
                : Words.rightAnswerIs.tr(args: [answer]),
            style: context.textStyles.headline.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

class _Result extends StatelessWidget {
  final QuizState state;

  const _Result({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final stars = Progress.stars(state.percent);
    final passed = Progress.passed(state.percent);
    final result = Column(
      children: [
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: .center,
          children: [
            for (var i = 0; i < 3; i++)
              PopIn(
                delay: Duration(milliseconds: 150 + 180 * i),
                child: Icon(
                  i < stars ? CupertinoIcons.star_fill : CupertinoIcons.star,
                  size: 52,
                  color: i < stars
                      ? CupertinoColors.systemYellow
                      : context.appColors.disabled,
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          Words.correctOf.tr(
            args: ['${state.correct}', '${state.questions.length}'],
          ),
          style: context.textStyles.pageTitle.copyWith(fontSize: 34),
        ),
        Text('${state.percent}%', style: context.textStyles.secondary),
        const SizedBox(height: 16),
        Text(
          [
            passed
                ? Words.passed.str
                : Words.notPassed.tr(args: ['${Progress.passPercent}']),
            if (state.missed.isNotEmpty) Words.missedToReview.str,
          ].join('\n'),
          textAlign: .center,
          style: context.textStyles.body.copyWith(
            color: context.appColors.textSecondary,
          ),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          child: CupertinoButton.filled(
            onPressed: context.pop,
            child: Text(Words.done.str),
          ),
        ),
        CupertinoButton(
          onPressed: () =>
              context.read<QuizCubit>().restart(context.locale.languageCode),
          child: Text(Words.retry.str),
        ),
      ],
    );
    return passed ? Confetti(child: result) : result;
  }
}
