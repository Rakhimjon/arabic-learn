//
//  typing_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Typing in Arabic: words by meaning and sound, sentences by sound, checked
//  letter by letter. Vowel marks and punctuation are not asked for.
//

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../notebook/notebook_cubit.dart';
import '../var_status.dart';

part 'typing_cubit.freezed.dart';
part 'typing_state.dart';

@injectable
class TypingCubit extends Cubit<TypingState> {
  final ContentFacade _content;
  final AppCache _cache;

  TypingCubit(this._content, this._cache) : super(const .initial());

  int? _lessonId;

  Future<void> load(int lessonId, String lang) async {
    emit(state.copyWith(loadStatus: .loading()));
    final result = await _content.lesson(lessonId);
    if (isClosed) return;
    result.fold((e) => emit(state.copyWith(loadStatus: .fail(e))), (lesson) {
      _lessonId = lesson.id;
      emit(
        TypingState.initial(
          loadStatus: .success(),
          number: lesson.number,
          // A sentence of your own has no answer to check it with.
          queue: NotebookCubit.tasksOf(
            lesson,
            lang,
            _cache.typingTimes(lesson.id),
          ).where((t) => t.part != .own).toList(),
        ),
      );
    });
  }

  void type(String letters) {
    if (state.task == null || state.checked) return;
    // One space between words, none before the first.
    if (letters == ' ' && (state.typed.isEmpty || state.typed.endsWith(' '))) {
      return;
    }
    emit(state.copyWith(typed: state.typed + letters));
  }

  void erase() {
    final typed = state.typed;
    if (typed.isEmpty || state.checked) return;
    emit(state.copyWith(typed: typed.substring(0, typed.length - 1)));
  }

  /// Shows the answer. A wrong word goes back to today's review.
  Future<void> check() async {
    final task = state.task;
    if (task == null || state.checked) return;
    final wrongWord = state.mistake != null && task.part == .word;
    emit(
      state.copyWith(
        checked: true,
        missed: {...state.missed, if (wrongWord) task.arabic},
      ),
    );
    if (wrongWord) await _cache.markMissed([task.arabic]);
  }

  /// A wrong line is typed again at the end.
  Future<void> next() async {
    final task = state.task;
    if (task == null || !state.checked) return;
    final queue = [...state.queue, if (state.mistake != null) task];
    final index = state.index + 1;
    emit(state.copyWith(queue: queue, index: index, typed: '', checked: false));
    if (index == queue.length) await _cache.countTyping(_lessonId!);
  }
}

/// The letters to type for [arabic]: no vowel marks, no punctuation, one
/// space between words. Unlike plainArabic it keeps أ إ آ ة ى apart.
String lettersOf(String arabic) => arabic
    .replaceAll(RegExp('[\u064B-\u065F\u0670\u0640]'), '')
    .replaceAll(RegExp('[^\u0621-\u064A]+'), ' ')
    .trim();

/// The first wrong letter: [need] should be there, [got] was typed instead.
/// One of them is null when a letter is missing or not needed.
typedef TypingMistake = ({String? need, String? got});

/// Null when [typed] is right.
TypingMistake? typingMistake(String arabic, String typed) {
  final need = lettersOf(arabic), got = typed.trim();
  if (need == got) return null;
  var i = 0;
  while (i < need.length && i < got.length && need[i] == got[i]) {
    i++;
  }
  if (i == got.length) return (need: need[i], got: null);
  if (i == need.length) return (need: null, got: got[i]);
  if (need.substring(i + 1).startsWith(got[i]) && got.length < need.length) {
    return (need: need[i], got: null);
  }
  if (got.substring(i + 1).startsWith(need[i]) && got.length > need.length) {
    return (need: null, got: got[i]);
  }
  return (need: need[i], got: got[i]);
}
