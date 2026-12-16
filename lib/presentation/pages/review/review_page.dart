//
//  review_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Flashcards due today: Arabic on the front, picture and meaning on the back.
//

import 'package:arabic_learn/application/review/review_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/listen_button.dart';
import '../../widgets/word_picture.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => di<ReviewCubit>()..load(),
    child: Scaffold(
      appBar: AppBar(title: Text(Words.review.str)),
      body: BlocBuilder<ReviewCubit, ReviewState>(
        builder: (context, state) {
          final card = state.current;
          if (card != null) return _CardScreen(state: state, card: card);
          return _Empty(noWords: state.deckSize == 0);
        },
      ),
    ),
  );
}

class _CardScreen extends StatelessWidget {
  final ReviewState state;
  final WordCard card;

  const _CardScreen({required this.state, required this.card});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReviewCubit>();
    return Padding(
      padding: const .all(16),
      child: Column(
        children: [
          Text(
            Words.dueTodayBox.tr(args: ['${state.due.length}', '${card.box}']),
            style: context.textStyles.secondary,
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: cubit.flip,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 300),
              padding: const .all(24),
              decoration: BoxDecoration(
                color: context.appColors.surface,
                borderRadius: .circular(20),
                boxShadow: [
                  BoxShadow(color: context.appColors.shadow, blurRadius: 16),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Column(
                  key: ValueKey(state.isFlipped),
                  mainAxisAlignment: .center,
                  children: [
                    if (state.isFlipped && card.image != null)
                      WordPicture(card.image!, size: 120),
                    Directionality(
                      textDirection: .rtl,
                      child: Text(
                        card.arabic,
                        textAlign: .center,
                        style: context.textStyles.arabic(size: 52),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.isFlipped ? card.meaning : Words.tapToSee.str,
                      textAlign: .center,
                      style: state.isFlipped
                          ? context.textStyles.pageTitle
                          : context.textStyles.secondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          ListenButton(arabic: card.arabic),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.orange,
                    minimumSize: const Size.fromHeight(52),
                  ),
                  icon: const Icon(CupertinoIcons.arrow_counterclockwise),
                  label: Text(Words.again.str),
                  onPressed: state.isFlipped
                      ? () => cubit.answer(knewIt: false)
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: context.appColors.success,
                    minimumSize: const Size.fromHeight(52),
                  ),
                  icon: const Icon(CupertinoIcons.checkmark_alt),
                  label: Text(Words.knewIt.str),
                  onPressed: state.isFlipped
                      ? () => cubit.answer(knewIt: true)
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  final bool noWords;

  const _Empty({required this.noWords});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const .all(32),
      child: Column(
        mainAxisSize: .min,
        children: [
          Icon(
            noWords
                ? CupertinoIcons.rectangle_on_rectangle_angled
                : CupertinoIcons.checkmark_circle,
            size: 56,
            color: context.appColors.hint,
          ),
          const SizedBox(height: 16),
          Text(
            noWords ? Words.noWordsYet.str : Words.allDone.str,
            style: context.textStyles.pageTitle,
          ),
          const SizedBox(height: 8),
          Text(
            noWords ? Words.noWordsDesc.str : Words.allDoneDesc.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          ),
        ],
      ),
    ),
  );
}
