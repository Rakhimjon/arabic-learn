//
//  review_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  The review tab: cards due today, flip, then I knew it / Again.
//

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/models/progress/word_card.dart';
import '../../infrastructure/services/cache/app_cache.dart';

part 'review_cubit.freezed.dart';
part 'review_state.dart';

@injectable
class ReviewCubit extends Cubit<ReviewState> {
  final AppCache _cache;
  late final StreamSubscription<void> _deckSub;

  /// Reloads on every deck change: words added by a lesson, or an answer here.
  ReviewCubit(this._cache) : super(const .initial()) {
    _deckSub = _cache.deckChanges.listen((_) => load());
  }

  @override
  Future<void> close() {
    _deckSub.cancel();
    return super.close();
  }

  void load() {
    final now = DateTime.now();
    final deck = _cache.deck;
    final due = deck.where((c) => c.isDue(now)).toList()
      ..sort((a, b) => a.due.compareTo(b.due));
    emit(ReviewState.initial(deckSize: deck.length, due: due));
  }

  void flip() => emit(state.copyWith(isFlipped: !state.isFlipped));

  Future<void> answer({required bool knewIt}) async {
    final card = state.current;
    if (card == null || !state.isFlipped) return;
    // The deck stream then reloads; an "Again" card is due now, so it comes back last.
    await _cache.saveCard(card.answered(knewIt: knewIt, now: DateTime.now()));
  }
}
