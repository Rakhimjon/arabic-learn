//
//  tutor_cubit.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Tutor tab: a streamed chat with Gemini online, or with the downloaded
//  model when there is no internet or Firebase. The tutor knows the
//  last opened lesson and can practise it; in Arabic-only mode it speaks
//  simple Arabic and reads each answer aloud.
//

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/facades/content_facade.dart';
import '../../domain/models/content/lesson_model.dart';
import '../../infrastructure/services/cache/app_cache.dart';
import '../../infrastructure/services/speech/speech_service.dart';
import '../../infrastructure/services/sync/sync_service.dart';
import '../../infrastructure/services/tutor/tutor_service.dart';

part 'tutor_cubit.freezed.dart';
part 'tutor_state.dart';

@injectable
class TutorCubit extends Cubit<TutorState> {
  final TutorService _tutor;
  final ContentFacade _content;
  final AppCache _cache;
  final SpeechService _speech;
  final SyncService _firebase;

  /// Online questions a day on one device, to keep the bill predictable.
  static const dailyLimit = 50;

  /// Longest wait for the next piece of an online answer.
  static const answerTimeout = Duration(seconds: 30);

  /// The tutor tab is open: a late answer is not read aloud in another one.
  var isShown = true;

  TutorCubit(
    this._tutor,
    this._content,
    this._cache,
    this._speech,
    this._firebase,
  ) : super(const TutorState());

  /// Same rules as the iOS app's TutorPrompt, answering in the app language,
  /// or only in simple Arabic. With a [lesson], it practises that lesson.
  /// With a [scene], it plays a role instead.
  static String instructions(
    String language, {
    bool arabicOnly = false,
    TutorScene? scene,
    LessonModel? lesson,
  }) {
    final words = lesson?.words
        .take(20)
        .map((w) => '${w.arabic} = ${w.english}')
        .join(', ');
    if (scene != null) return _sceneRules(scene, language, words);
    final teacher = arabicOnly
        ? 'You are a kind, patient Arabic teacher talking with a beginner who '
              'studies the Madinah Arabic books. Speak ONLY in very simple '
              'Arabic with full harakat. Never use any other language, even '
              'if the student does. Use short sentences: at most 3 in each '
              'answer. If the student makes a mistake, say the correct '
              'Arabic sentence kindly.'
        : 'You are a kind, patient Arabic teacher. Your student is a '
              'beginner who studies the Madinah Arabic books. Always answer '
              'in simple $language. Write every Arabic word with full harakat '
              'and give its meaning. Keep answers short: at most 120 words.';
    final grammar = lesson == null
        ? ' Use only easy grammar: هٰذَا, ذٰلِكَ, مَا, مَنْ, أَ, اَلْ, فِي, عَلَى, '
              'أَيْنَ, iḍāfa, هٰذِهِ and the feminine ة.'
        : ' The student is now on the lesson "${lesson.title}" '
              '(${lesson.topic}). Its words: '
              '$words. '
              'Use these words and grammar the student has already met.';
    return '$teacher$grammar When the student asks to practise, ask ONE '
        'short question at a time, wait for the answer, say if it is right, '
        'correct it gently, then ask the next question. If you are not sure '
        'about something, say so. Write plain text without Markdown.';
  }

  /// Typed and recognized Arabic has no harakat, so the model must not
  /// "correct" them; and a beginner may get stuck and ask for help.
  static String _sceneRules(TutorScene scene, String language, String? words) =>
      'Role-play with a beginner who studies the Madinah Arabic books. You '
      'play ${scene.role}. The goal of the student: ${scene.goal}. Stay in '
      'your role and speak ONLY in very simple Arabic with full harakat: one '
      'or two short sentences, then wait for the student. Never say the '
      "student's lines and do not reach the goal for them. If the student "
      'makes a mistake, stay in your role and use the correct form in your '
      'answer. If the student does not understand, is stuck or writes in '
      'another language, give the one short Arabic sentence they need with '
      'its meaning in $language, then go on. When the goal is reached, say '
      'goodbye in your role. Then start a new paragraph in simple $language: '
      'say that the goal is reached and act as a careful Arabic teacher. '
      'Silently reread every message of the student, from the first one, and '
      'check each word: masculine and feminine (هذا / هذه), pronouns, verb '
      'forms, word order. Then write only the mistakes, at most two: quote '
      'the wrong words, give the correct Arabic sentence and the reason in '
      'one short sentence. The student types without harakat and without '
      'hamza, so ا also stands for أ, إ and آ (اشتري is أَشْتَرِي): that is '
      'correct, never mention it. If no other mistake is left, just say that '
      'there were no mistakes; do not invent any.'
      '${words == null ? '' : ' Use these words the student knows where they '
                'fit: $words.'}'
      ' Write plain text without Markdown.';

  late String _language;
  LessonModel? _lesson;

  /// Grows with every new chat, so an answer to the old one is dropped.
  var _session = 0;

  Future<void> init(String language) async {
    _language = language;
    final lesson = await _content.lesson(_cache.lastLessonId ?? 1);
    _lesson = lesson.fold((_) => null, (l) => l);
    final online = await _firebase.ready();
    if (isClosed) return;
    emit(state.copyWith(lesson: _lesson, online: online));
    if (online) await _load();
    try {
      final installed = await _tutor.isInstalled();
      if (isClosed) return;
      emit(state.copyWith(offlineInstalled: installed));
      if (online) return;
      if (installed) return await _load();
      emit(state.copyWith(stage: TutorStage.notInstalled));
    } catch (_) {
      if (!online && !isClosed) {
        emit(state.copyWith(stage: TutorStage.failed));
      }
    }
  }

  Future<void> download() async {
    emit(state.copyWith(stage: TutorStage.downloading, progress: 0));
    try {
      await _tutor.download((p) => emit(state.copyWith(progress: p)));
      emit(state.copyWith(offlineInstalled: true));
      await _load();
    } catch (_) {
      // The online tutor still works without the download.
      emit(
        state.copyWith(
          stage: state.online ? TutorStage.ready : TutorStage.failed,
        ),
      );
    }
  }

  Future<void> _load() async {
    emit(state.copyWith(stage: TutorStage.loading));
    try {
      final rules = instructions(
        _language,
        arabicOnly: state.arabicOnly,
        scene: state.scene,
        lesson: _lesson,
      );
      state.online ? _tutor.startOnline(rules) : await _tutor.start(rules);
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
    final session = _session;
    final history = [...state.messages, TutorMessage(q, isUser: true)];
    emit(state.copyWith(messages: history, isAnswering: true));
    var answer = '';
    var notice = TutorNotice.noAnswer;
    StreamIterator<String>? chunks;
    try {
      final now = DateTime.now();
      if (state.online && _cache.tutorAsked(now) >= dailyLimit) {
        notice = TutorNotice.dailyLimit;
        throw StateError('Daily limit reached');
      }
      if (state.online) await _cache.countTutorQuestion(now);
      final online = state.online;
      chunks = StreamIterator(online ? _tutor.askOnline(q) : _tutor.ask(q));
      // Only online: a slow phone may think longer than this by itself.
      while (await (online
          ? chunks.moveNext().timeout(answerTimeout)
          : chunks.moveNext())) {
        if (session != _session || isClosed) return;
        answer += chunks.current;
        emit(
          state.copyWith(
            messages: [...history, TutorMessage(answer, isUser: false)],
          ),
        );
      }
      if (session != _session || isClosed) return;
      if (answer.isEmpty) throw StateError('Empty answer');
      // A role-play's first line is sent by the app, not by the learner.
      if (state.scene == null || history.length > 1) {
        await _cache.logToday(.tutor);
      }
      // Answers in Arabic are meant to be heard, like a teacher talking.
      // The notes after a role-play are not: they also quote the mistakes.
      final spoken = answer
          .split('\n')
          .where((line) => !line.contains(_latin))
          .join('\n')
          .trim();
      if (isShown &&
          state.inArabic &&
          spoken.isNotEmpty &&
          await _speech.prepare()) {
        await _speech.speak(spoken);
      }
    } catch (e) {
      debugPrint('Tutor gave no answer: $e');
      if (session != _session || isClosed) return;
      if (answer.isEmpty) {
        // The downloaded model takes over when Gemini cannot answer.
        if (state.online && state.offlineInstalled) {
          emit(
            state.copyWith(
              online: false,
              isAnswering: false,
              messages: history.sublist(0, history.length - 1),
            ),
          );
          await _load();
          return ask(q);
        }
        emit(
          state.copyWith(messages: [...history, TutorMessage.notice(notice)]),
        );
      }
    } finally {
      // Not awaited: cancelling a hanging stream hangs too.
      unawaited(chunks?.cancel());
    }
    if (session != _session || isClosed) return;
    emit(state.copyWith(isAnswering: false));
  }

  /// Switches between the app language and Arabic only: a new chat.
  Future<void> setArabicOnly(bool value) async {
    if (value == state.arabicOnly) return;
    emit(state.copyWith(arabicOnly: value));
    await newChat();
  }

  /// Clears the chat; a role-play ends unless a new [scene] is given.
  Future<void> newChat({TutorScene? scene}) async {
    _session++;
    if (state.isAnswering) await _tutor.stop();
    await _speech.stop();
    emit(state.copyWith(messages: [], isAnswering: false, scene: scene));
    await _load();
  }

  /// Starts a role-play. The student greets first, so the tutor answers in
  /// its role at once.
  Future<void> startScene(TutorScene scene) async {
    await newChat(scene: scene);
    await ask('السَّلَامُ عَلَيْكُمْ!');
  }
}

final _latin = RegExp('[A-Za-z]');
