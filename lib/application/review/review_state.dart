part of 'review_cubit.dart';

@freezed
abstract class ReviewState with _$ReviewState {
  const ReviewState._();

  const factory ReviewState.initial({
    @Default(0) int deckSize,
    @Default([]) List<WordCard> due,
    @Default(false) bool isFlipped,
  }) = _Initial;

  WordCard? get current => due.firstOrNull;
}
