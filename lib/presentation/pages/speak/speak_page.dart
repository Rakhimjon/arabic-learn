//
//  speak_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Speak tab: say the last opened lesson's words and sentences from memory.
//  By ear: listen without the text, read along, hide it, say it. Or see only
//  the meaning and say the Arabic. Then compare and rate yourself.
//

import 'package:arabic_learn/application/speak/speak_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';
import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/motion.dart';
import '../../widgets/word_picture.dart';
import '../quiz/widgets/speak_write.dart';
import '../tutor/tutor_page.dart' show LinearProgressBar;
import 'widgets/hear_yourself.dart';

class SpeakPage extends StatefulWidget {
  const SpeakPage({super.key});

  @override
  State<SpeakPage> createState() => _SpeakPageState();
}

class _SpeakPageState extends State<SpeakPage> {
  final _cubit = di<SpeakCubit>();
  GoRouter? _router;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The tab stays alive: reload when it is shown after another lesson.
    _router?.routerDelegate.removeListener(_onRoute);
    _router = GoRouter.of(context)..routerDelegate.addListener(_onRoute);
    _load();
  }

  void _onRoute() {
    final path = _router!.routerDelegate.currentConfiguration.uri.path;
    if (path == RoutesPath.speak) _load();
  }

  void _load() => _cubit.load(context.locale.languageCode);

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_onRoute);
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _cubit,
    child: BlocConsumer<SpeakCubit, SpeakState>(
      // The old line must not sound over the next one, or give away the text
      // that was just hidden.
      listenWhen: (a, b) =>
          a.mode != b.mode ||
          a.index != b.index ||
          a.step != b.step && b.step == .say,
      listener: (_, _) => di<SpeechService>().stop(),
      builder: (context, state) => IosPage(
        title: Words.speak.str,
        status: state.loadStatus,
        onRetry: _load,
        slivers: [
          SliverPadding(
            padding: const .all(20),
            sliver: SliverToBoxAdapter(
              // Without it in another tab, so that its mic goes off.
              child: TickerMode.valuesOf(context).enabled
                  ? _Round(state: state)
                  : const SizedBox(),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Round extends StatelessWidget {
  final SpeakState state;

  const _Round({required this.state});

  @override
  Widget build(BuildContext context) {
    final line = state.line;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        CupertinoSlidingSegmentedControl<SpeakMode>(
          groupValue: state.mode,
          onValueChanged: (m) => context.read<SpeakCubit>().setMode(m!),
          children: {
            SpeakMode.byEar: Text(Words.speakByEar.str),
            SpeakMode.fromMeaning: Text(Words.speakFromMeaning.str),
            if (state.canAnswer) SpeakMode.answer: Text(Words.speakAnswer.str),
          },
        ),
        const SizedBox(height: 16),
        Text(
          state.mode == .answer
              ? Words.speakFromKnown.str
              : Words.speakFromLesson.tr(args: ['${state.number}']),
          style: context.textStyles.secondary,
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: .circular(2),
          child: LinearProgressBar(
            value: state.queue.isEmpty ? 0 : state.index / state.queue.length,
          ),
        ),
        const SizedBox(height: 20),
        SlideSwitcher(
          child: Container(
            key: ValueKey((state.mode, state.index, line)),
            padding: const .all(20),
            decoration: BoxDecoration(
              color: context.appColors.surface,
              borderRadius: .circular(18),
            ),
            child: line == null
                ? _Finished(count: state.lineCount)
                : _Line(state: state, line: line),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          Words.speakOtherLesson.str,
          textAlign: .center,
          style: context.textStyles.secondary.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}

/// One line: what is shown and what to do next depends on the step.
class _Line extends StatelessWidget {
  final SpeakState state;
  final SpeakLine line;

  const _Line({required this.state, required this.line});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SpeakCubit>();
    final step = state.step;
    final match = state.match;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          switch (step) {
            .listen => Words.speakHintListen.str,
            .read => Words.speakHintRead.str,
            .say when state.mode == .byEar => Words.speakHintSay.str,
            .say when state.mode == .answer => Words.speakHintAnswer.str,
            .say => Words.speakHintMeaning.str,
            .rate => Words.speakHintRate.str,
          },
          textAlign: .center,
          style: context.textStyles.secondary,
        ),
        const SizedBox(height: 12),
        if (line.question case final question?) ...[
          Row(
            mainAxisAlignment: .center,
            children: [
              ListenButton(arabic: question),
              Flexible(child: ArabicText(question, size: 28)),
            ],
          ),
          const SizedBox(height: 8),
          Center(child: WordPicture(line.image!, size: 110)),
          const SizedBox(height: 8),
        ],
        if (step == .read || step == .rate)
          Center(child: ArabicText(line.arabic, size: 40)),
        if (step != .listen) ...[
          const SizedBox(height: 6),
          Text(
            line.meaning,
            textAlign: .center,
            // The only clue while saying it, so it must be easy to read.
            style: step == .say
                ? context.textStyles.pageTitle
                : context.textStyles.secondary,
          ),
        ],
        if (step != .say)
          Center(
            child: ListenButton(
              arabic: line.arabic,
              size: step == .listen ? 64 : 30,
            ),
          ),
        // Kept while rating, to compare what was heard with the answer.
        if (step == .say || step == .rate)
          Speaker(
            key: const ValueKey('mic'),
            target: line.arabic,
            done: step == .rate,
            onHeard: cubit.reveal,
          ),
        if (step == .rate && match != null) _Score(match: match),
        const SizedBox(height: 12),
        if (step == .rate) ...[
          HearYourself(arabic: line.arabic),
          const SizedBox(height: 20),
        ],
        switch (step) {
          .listen => CupertinoButton.filled(
            onPressed: cubit.showText,
            child: Text(Words.showText.str),
          ),
          .read => CupertinoButton.filled(
            onPressed: cubit.hideText,
            child: Text(Words.hideAndSay.str),
          ),
          .say => CupertinoButton(
            onPressed: cubit.reveal,
            child: Text(Words.showAnswer.str),
          ),
          .rate => _Ratings(onRate: cubit.rate),
        },
      ],
    );
  }
}

class _Ratings extends StatelessWidget {
  final void Function(SpeakRating) onRate;

  const _Ratings({required this.onRate});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Column(
      children: [
        Text(Words.howWasIt.str, style: context.textStyles.headline),
        const SizedBox(height: 10),
        Row(
          spacing: 10,
          children: [
            for (final (rating, icon, label, color) in [
              (
                SpeakRating.hard,
                CupertinoIcons.arrow_counterclockwise,
                Words.hard.str,
                CupertinoColors.systemOrange.resolveFrom(context),
              ),
              (
                SpeakRating.ok,
                CupertinoIcons.equal,
                Words.okRating.str,
                c.primary,
              ),
              (
                SpeakRating.easy,
                CupertinoIcons.checkmark_alt,
                Words.easy.str,
                c.success,
              ),
            ])
              Expanded(
                child: CupertinoButton(
                  color: color,
                  borderRadius: .circular(14),
                  padding: const .symmetric(vertical: 10, horizontal: 4),
                  onPressed: () => onRate(rating),
                  // Icon above the text: three labels fit a small phone.
                  child: Column(
                    children: [
                      Icon(icon, color: CupertinoColors.white, size: 20),
                      const SizedBox(height: 2),
                      FittedBox(
                        fit: .scaleDown,
                        child: Text(
                          label,
                          style: const TextStyle(
                            color: CupertinoColors.white,
                            fontWeight: .w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Finished extends StatelessWidget {
  final int count;

  const _Finished({required this.count});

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
      Text(
        Words.roundDone.tr(args: ['$count']),
        textAlign: .center,
        style: context.textStyles.headline,
      ),
      const SizedBox(height: 16),
      CupertinoButton.filled(
        onPressed: context.read<SpeakCubit>().nextRound,
        child: Text(Words.nextRound.str),
      ),
    ],
  );
}

/// Green when it passes, orange otherwise, popping in.
class _Score extends StatelessWidget {
  final double match;

  const _Score({required this.match});

  @override
  Widget build(BuildContext context) {
    final passed = match >= passMatch;
    final color = passed
        ? context.appColors.success
        : CupertinoColors.systemOrange.resolveFrom(context);
    return Shake(
      key: ValueKey(match),
      active: !passed,
      child: PopIn(
        child: Padding(
          padding: const .only(top: 12),
          child: Row(
            mainAxisAlignment: .center,
            children: [
              Icon(
                passed
                    ? CupertinoIcons.checkmark_circle_fill
                    : CupertinoIcons.arrow_counterclockwise_circle_fill,
                color: color,
              ),
              const SizedBox(width: 8),
              Text(
                passed
                    ? '${Words.correct.str} ${Words.matchPercent.tr(args: ['${(match * 100).round()}'])}'
                    : Words.matchPercent.tr(args: ['${(match * 100).round()}']),
                style: context.textStyles.headline.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
