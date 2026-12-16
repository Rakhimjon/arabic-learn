//
//  tutor_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Tutor tab: model download, then a streamed chat.
//

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../infrastructure/services/tutor/tutor_service.dart';

part 'tutor_cubit.freezed.dart';
part 'tutor_state.dart';

@injectable
class TutorCubit extends Cubit<TutorState> {
  final TutorService _tutor;

  TutorCubit(this._tutor) : super(const TutorState());

  /// Same rules as the iOS app's TutorPrompt, answering in the app language.
  static String instructions(String language) =>
      'You are a kind, patient Arabic teacher. Your student is a beginner who '
      'studies the Madinah Arabic books. Always answer in simple $language. '
      'Write every Arabic word with full harakat and give its meaning. '
      'Keep answers short: at most 120 words. Use only easy grammar: '
      'هٰذَا, ذٰلِكَ, مَا, مَنْ, أَ, اَلْ, فِي, عَلَى, أَيْنَ, iḍāfa, هٰذِهِ and the '
      'feminine ة. If you are not sure about something, say so.';

  late String _language;

  Future<void> init(String language) async {
    _language = language;
    try {
      if (await _tutor.isInstalled()) return await _load();
      emit(state.copyWith(stage: TutorStage.notInstalled));
    } catch (_) {
      emit(state.copyWith(stage: TutorStage.failed));
    }
  }

  Future<void> download() async {
    emit(state.copyWith(stage: TutorStage.downloading, progress: 0));
    try {
      await _tutor.download((p) => emit(state.copyWith(progress: p)));
      await _load();
    } catch (_) {
      emit(state.copyWith(stage: TutorStage.failed));
    }
  }

  Future<void> _load() async {
    emit(state.copyWith(stage: TutorStage.loading));
    try {
      await _tutor.start(instructions(_language));
      emit(state.copyWith(stage: TutorStage.ready));
    } catch (_) {
      emit(state.copyWith(stage: TutorStage.failed));
    }
  }

  Future<void> ask(String question) async {
    final q = question.trim();
    if (q.isEmpty || state.isAnswering || state.stage != TutorStage.ready) {
      return;
    }
    final history = [...state.messages, TutorMessage(q, isUser: true)];
    emit(state.copyWith(messages: history, isAnswering: true));
    var answer = '';
    try {
      await for (final chunk in _tutor.ask(q)) {
        answer += chunk;
        emit(
          state.copyWith(
            messages: [...history, TutorMessage(answer, isUser: false)],
          ),
        );
      }
    } catch (_) {
      if (answer.isEmpty) {
        emit(
          state.copyWith(
            messages: [...history, const TutorMessage('…', isUser: false)],
          ),
        );
      }
    }
    emit(state.copyWith(isAnswering: false));
  }

  Future<void> newChat() async {
    if (state.isAnswering) await _tutor.stop();
    emit(state.copyWith(messages: [], isAnswering: false));
    await _load();
  }
}
