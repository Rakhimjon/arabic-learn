//
//  typing_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Typing practice: hear a word or a sentence, type it with the keys on the
//  page or a computer's keyboard, and see the first wrong letter.
//

import 'package:arabic_learn/application/typing/typing_cubit.dart';
import 'package:arabic_learn/common/extensions/mediaquery_extensions.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/motion.dart';
import '../notebook/notebook_page.dart' show WritingFinished;
import '../tutor/tutor_page.dart' show LinearProgressBar;
import 'widgets/arabic_keys.dart';

class TypingPage extends StatelessWidget {
  final int lessonId;

  const TypingPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    return BlocProvider(
      create: (_) => di<TypingCubit>()..load(lessonId, lang),
      child: BlocConsumer<TypingCubit, TypingState>(
        // Both hands stay on the keyboard: every new line is read aloud.
        listenWhen: (a, b) =>
            b.task != null && (a.index != b.index || a.task == null),
        listener: (_, state) => di<SpeechService>().speak(state.task!.arabic),
        builder: (context, state) => Focus(
          autofocus: true,
          onKeyEvent: (node, event) =>
              _onKey(context.read<TypingCubit>(), node, event),
          child: IosPage(
            largeTitle: false,
            title: [
              Words.typingTask.str,
              if (state.number != null)
                Words.lessonNumber.tr(args: ['${state.number}']),
            ].join(' · '),
            status: state.loadStatus,
            onRetry: () => context.read<TypingCubit>().load(lessonId, lang),
            slivers: [
              SliverPadding(
                padding: const .all(16),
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
                    const SizedBox(height: 16),
                    SlideSwitcher(
                      child: Container(
                        key: ValueKey(state.index),
                        padding: const .all(16),
                        decoration: BoxDecoration(
                          color: context.appColors.surface,
                          borderRadius: .circular(18),
                        ),
                        child: state.task == null
                            ? WritingFinished(
                                title: Words.typingFinished.str,
                                missed: state.missed,
                              )
                            : _Task(state: state),
                      ),
                    ),
                    if (state.task != null && !state.checked) ...[
                      const SizedBox(height: 16),
                      ArabicKeys(
                        onType: context.read<TypingCubit>().type,
                        onErase: context.read<TypingCubit>().erase,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  KeyEventResult _onKey(TypingCubit cubit, FocusNode node, KeyEvent event) {
    final keys = HardwareKeyboard.instance;
    // Leave the browser its shortcuts, and Enter to a button chosen with Tab.
    if (event is KeyUpEvent ||
        cubit.state.task == null ||
        keys.isControlPressed ||
        keys.isMetaPressed ||
        keys.isAltPressed) {
      return .ignored;
    }
    final key = event.logicalKey;
    if (key == .backspace) {
      cubit.erase();
    } else if (key == .enter || key == .numpadEnter || key == .space) {
      if (!node.hasPrimaryFocus) return .ignored;
      if (key == .space) {
        cubit.type(' ');
      } else if (event is KeyDownEvent) {
        if (cubit.state.checked) {
          cubit.next();
        } else if (cubit.state.typed.isNotEmpty) {
          cubit.check();
        }
      }
    } else {
      final letters = arabicLettersOf(event, shift: keys.isShiftPressed);
      if (letters == null) return .ignored;
      cubit.type(letters);
    }
    return .handled;
  }
}

class _Task extends StatelessWidget {
  final TypingState state;

  const _Task({required this.state});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final cubit = context.read<TypingCubit>();
    final task = state.task!;
    final checked = state.checked;
    final mistake = state.mistake;
    final color = !checked
        ? c.primary
        : mistake == null
        ? c.success
        : c.error;
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          task.part == .dictation
              ? Words.typingHintSentence.str
              : Words.typingHintWord.str,
          textAlign: .center,
          style: context.textStyles.secondary,
        ),
        // The meaning would give the dictation away.
        if (task.part == .word || checked) ...[
          const SizedBox(height: 8),
          Text(
            task.meaning,
            textAlign: .center,
            style: context.textStyles.headline,
          ),
        ],
        Center(child: ListenButton(arabic: task.arabic, size: 36)),
        Container(
          constraints: const BoxConstraints(minHeight: 64),
          alignment: .center,
          padding: const .symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            border: .all(color: color, width: 1.5),
            borderRadius: .circular(12),
          ),
          child: ArabicText(state.typed, size: 30),
        ),
        if (checked) ...[
          const SizedBox(height: 10),
          if (mistake == null)
            PopIn(
              child: Text(
                Words.correct.str,
                textAlign: .center,
                style: context.textStyles.headline.copyWith(color: color),
              ),
            )
          else if (state.typed.isNotEmpty)
            Text(
              _explain(mistake),
              textAlign: .center,
              style: context.textStyles.headline.copyWith(color: color),
            ),
          Center(child: ArabicText(task.arabic, size: 34)),
        ],
        const SizedBox(height: 12),
        CupertinoButton.filled(
          onPressed: checked ? cubit.next : cubit.check,
          child: Text(
            checked
                ? Words.next.str
                : state.typed.isEmpty
                ? Words.showAnswer.str
                : Words.check.str,
          ),
        ),
        if (context.isDesktop && !checked) ...[
          const SizedBox(height: 10),
          Text(
            Words.typingKeyboardHint.str,
            textAlign: .center,
            style: context.textStyles.secondary.copyWith(fontSize: 13),
          ),
        ],
      ],
    );
  }

  String _explain(TypingMistake mistake) {
    // Marks keep the Arabic letter in its place inside the sentence.
    String show(String letter) =>
        letter == ' ' ? Words.space.str : '\u2068$letter\u2069';
    return switch (mistake) {
      (need: final need?, got: final got?) => Words.typingWrong.tr(
        args: [show(need), show(got)],
      ),
      (need: final need?, got: _) => Words.typingMissing.tr(args: [show(need)]),
      (need: _, got: final got) => Words.typingExtra.tr(args: [show(got!)]),
    };
  }
}
