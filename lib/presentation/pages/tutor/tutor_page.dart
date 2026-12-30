//
//  tutor_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Tutor tab: an iMessage-style chat, online or with a downloaded model.
//  Type or speak; practise the last lesson; Arabic-only mode talks back.
//

import 'dart:math';

import 'package:arabic_learn/application/tutor/tutor_cubit.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:arabic_learn/infrastructure/services/tutor/tutor_service.dart';
import 'package:arabic_learn/presentation/widgets/ios_page.dart';
import 'package:arabic_learn/presentation/widgets/listen_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show SelectableText;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart';

class TutorPage extends StatelessWidget {
  const TutorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.locale.languageCode == 'uz' ? 'Uzbek' : 'English';
    return BlocProvider(
      create: (_) => di<TutorCubit>()..init(language),
      child: BlocBuilder<TutorCubit, TutorState>(
        builder: (context, state) => CupertinoPageScaffold(
          backgroundColor: context.appColors.scaffoldBackground,
          navigationBar: CupertinoNavigationBar(
            middle: Text(Words.tutor.str),
            trailing:
                state.stage == TutorStage.ready && state.messages.isNotEmpty
                ? CupertinoButton(
                    padding: .zero,
                    onPressed: context.read<TutorCubit>().newChat,
                    child: Icon(
                      CupertinoIcons.square_pencil,
                      semanticLabel: Words.newChat.str,
                    ),
                  )
                : null,
          ),
          child: SafeArea(
            // Same readable column as IosPage on wide windows.
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: IosPage.maxContentWidth,
                ),
                child: switch (state.stage) {
                  TutorStage.ready => _Chat(state: state),
                  _ => _Setup(state: state),
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Download, loading and error states.
class _Setup extends StatelessWidget {
  final TutorState state;

  const _Setup({required this.state});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TutorCubit>();
    final c = context.appColors;
    return Center(
      child: SingleChildScrollView(
        padding: const .all(32),
        child: Column(
          mainAxisSize: .min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: c.primary.withValues(alpha: 0.12),
                shape: .circle,
              ),
              child: Icon(CupertinoIcons.sparkles, size: 44, color: c.primary),
            ),
            const SizedBox(height: 20),
            Text(Words.tutor.str, style: context.textStyles.pageTitle),
            const SizedBox(height: 8),
            Text(
              Words.tutorIntro.str,
              textAlign: .center,
              style: context.textStyles.secondary,
            ),
            const SizedBox(height: 28),
            ...switch (state.stage) {
              TutorStage.checking || TutorStage.loading => [
                const CupertinoActivityIndicator(radius: 14),
                const SizedBox(height: 12),
                Text(
                  Words.tutorLoading.str,
                  style: context.textStyles.secondary,
                ),
              ],
              TutorStage.downloading => [
                ClipRRect(
                  borderRadius: .circular(4),
                  child: LinearProgressBar(value: state.progress / 100),
                ),
                const SizedBox(height: 12),
                Text(
                  Words.tutorDownloading.tr(args: ['${state.progress}']),
                  style: context.textStyles.secondary,
                ),
              ],
              TutorStage.failed => [
                Text(
                  Words.tutorFailed.str,
                  textAlign: .center,
                  style: context.textStyles.secondary.copyWith(color: c.error),
                ),
                const SizedBox(height: 16),
                CupertinoButton.filled(
                  onPressed: cubit.download,
                  child: Text(Words.tryAgain.str),
                ),
              ],
              _ => [
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    onPressed: cubit.download,
                    child: Text(Words.tutorDownload.str),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  Words.tutorDownloadDesc.tr(args: ['${TutorService.sizeGb}']),
                  textAlign: .center,
                  style: context.textStyles.secondary.copyWith(fontSize: 13),
                ),
              ],
            },
          ],
        ),
      ),
    );
  }
}

/// Thin iOS-style progress bar.
class LinearProgressBar extends StatelessWidget {
  final double value;

  const LinearProgressBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) => Container(
    height: 6,
    color: context.appColors.surfaceSelected,
    alignment: AlignmentDirectional.centerStart,
    child: FractionallySizedBox(
      widthFactor: value.clamp(0, 1),
      child: Container(color: context.appColors.primary),
    ),
  );
}

class _Chat extends StatefulWidget {
  final TutorState state;

  const _Chat({required this.state});

  @override
  State<_Chat> createState() => _ChatState();
}

class _ChatState extends State<_Chat> {
  final _input = TextEditingController();
  final _stt = SpeechToText();
  bool? _sttReady;
  var _listening = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The router turns the ticker off for the tabs that are not open.
    final shown = TickerMode.valuesOf(context).enabled;
    context.read<TutorCubit>().isShown = shown;
    if (shown || !_listening) return;
    _stt.cancel();
    _listening = di<SpeechService>().micOn = false;
  }

  @override
  void dispose() {
    _stt.cancel();
    if (_listening) di<SpeechService>().micOn = false;
    _input.dispose();
    super.dispose();
  }

  void _send() {
    context.read<TutorCubit>().ask(_input.text);
    _input.clear();
  }

  /// Mic: Arabic when talking Arabic, else the app language. The words
  /// heard fill the field and are sent when the speaker stops.
  Future<void> _toggleMic() async {
    if (_listening) return _stt.stop();
    try {
      _sttReady ??= await _stt.initialize();
    } catch (_) {
      _sttReady = false;
    }
    if (_sttReady != true || !mounted) return;
    // The mic must not hear the app's own voice.
    await di<SpeechService>().stop();
    if (!mounted) return;
    // The whole app shares one recognizer, and its initialize() keeps only
    // the first callbacks: take them over on every listen.
    _stt
      ..statusListener = (s) {
        if (s == 'done' || s == 'notListening') _micOff();
      }
      ..errorListener = (_) => _micOff();
    final want = widget.state.inArabic ? 'ar' : context.locale.languageCode;
    final locales = await _stt.locales();
    if (!mounted) return;
    final locale = locales
        .where((l) => l.localeId.toLowerCase().startsWith(want))
        .firstOrNull
        ?.localeId;
    setState(() => _listening = di<SpeechService>().micOn = true);
    try {
      await _stt.listen(
        listenOptions: SpeechListenOptions(localeId: locale),
        onResult: (r) {
          if (!mounted) return;
          _input.text = r.recognizedWords;
          if (r.finalResult && r.recognizedWords.trim().isNotEmpty) _send();
        },
      );
    } catch (e) {
      debugPrint('speech_to_text: $e');
      _micOff();
    }
  }

  void _micOff() {
    if (_listening) di<SpeechService>().micOn = false;
    if (mounted) setState(() => _listening = false);
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final c = context.appColors;
    // Newest at the bottom: the list is reversed.
    final messages = state.messages.reversed.toList();
    final cubit = context.read<TutorCubit>();
    final lesson = state.lesson;
    final scene = state.scene;
    return Column(
      children: [
        Padding(
          padding: const .fromLTRB(16, 8, 16, 0),
          child: SizedBox(
            width: double.infinity,
            child: scene != null
                ? _Goal(scene: scene)
                : CupertinoSlidingSegmentedControl<bool>(
                    groupValue: state.arabicOnly,
                    onValueChanged: (v) => cubit.setArabicOnly(v ?? false),
                    children: {
                      false: Text(Words.tutorMyLanguage.str),
                      true: Text(Words.tutorArabicOnly.str),
                    },
                  ),
          ),
        ),
        Expanded(
          child: messages.isEmpty
              ? Center(
                  child: SingleChildScrollView(
                    padding: const .all(32),
                    child: Column(
                      children: [
                        Text(
                          '${state.online ? Words.tutorIntroOnline.str : Words.tutorIntro.str}'
                          '\n\n${Words.tutorExamples.str}',
                          textAlign: .center,
                          style: context.textStyles.secondary.copyWith(
                            height: 1.8,
                            fontFamilyFallback: [_arabicFont],
                          ),
                        ),
                        if (lesson != null) ...[
                          const SizedBox(height: 24),
                          CupertinoButton.tinted(
                            onPressed: state.isAnswering
                                ? null
                                : () => cubit.ask(
                                    state.arabicOnly
                                        ? 'هَيَّا نَتَدَرَّبْ عَلَى دَرْسِ «${lesson.title}»!'
                                        : Words.tutorPractice.tr(
                                            args: [lesson.title],
                                          ),
                                  ),
                            child: Text(
                              Words.tutorPractice.tr(args: [lesson.title]),
                              textAlign: .center,
                              style: TextStyle(
                                fontFamilyFallback: [_arabicFont],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        CupertinoListSection.insetGrouped(
                          margin: const .only(bottom: 8),
                          header: SectionHeader(Words.scenes.str),
                          footer: SectionFooter(Words.scenesFooter.str),
                          children: [
                            for (final s in TutorScene.values)
                              CupertinoListTile(
                                padding: const .symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                leading: Icon(s.icon),
                                title: Text(s.title, maxLines: 3),
                                subtitle: Text(s.goalText, maxLines: 6),
                                trailing: const CupertinoListTileChevron(),
                                onTap: () => cubit.startScene(s),
                              ),
                          ],
                        ),
                        if (state.online && !state.offlineInstalled) ...[
                          const SizedBox(height: 16),
                          CupertinoButton(
                            onPressed: cubit.download,
                            child: Text(
                              Words.tutorDownloadOffline.tr(
                                args: ['${TutorService.sizeGb}'],
                              ),
                              textAlign: .center,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  reverse: true,
                  padding: const .symmetric(horizontal: 12, vertical: 12),
                  itemCount: messages.length + (_waiting(state) ? 1 : 0),
                  itemBuilder: (context, i) {
                    if (_waiting(state)) {
                      if (i == 0) return const _Typing();
                      i--;
                    }
                    return _Bubble(message: messages[i]);
                  },
                ),
        ),
        Container(
          padding: const .fromLTRB(12, 8, 8, 8),
          color: c.surface.withValues(alpha: 0.92),
          child: Row(
            crossAxisAlignment: .end,
            children: [
              CupertinoButton(
                padding: const .only(right: 6, bottom: 2),
                minimumSize: const Size(36, 36),
                onPressed: state.isAnswering ? null : _toggleMic,
                child: Icon(
                  _listening
                      ? CupertinoIcons.mic_circle_fill
                      : CupertinoIcons.mic,
                  size: 30,
                  color: _listening ? c.error : c.primary,
                  semanticLabel: _listening
                      ? Words.stop.str
                      : Words.tutorSpeak.str,
                ),
              ),
              Expanded(
                child: CupertinoTextField(
                  controller: _input,
                  placeholder: Words.tutorHint.str,
                  minLines: 1,
                  maxLines: 5,
                  textInputAction: .send,
                  onSubmitted: (_) => _send(),
                  padding: const .symmetric(horizontal: 14, vertical: 9),
                  style: context.textStyles.body.copyWith(
                    fontFamilyFallback: [_arabicFont],
                  ),
                  decoration: BoxDecoration(
                    color: c.scaffoldBackground,
                    borderRadius: .circular(20),
                    border: Border.all(color: c.border, width: 0.5),
                  ),
                ),
              ),
              CupertinoButton(
                padding: const .only(left: 8, bottom: 2),
                minimumSize: const Size(36, 36),
                onPressed: state.isAnswering ? null : _send,
                child: Icon(
                  CupertinoIcons.arrow_up_circle_fill,
                  size: 34,
                  color: state.isAnswering ? c.border : c.primary,
                  semanticLabel: Words.send.str,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Answer requested but no text streamed yet.
  bool _waiting(TutorState s) =>
      s.isAnswering && (s.messages.lastOrNull?.isUser ?? false);
}

/// Arabic words with the spaces between them, harakat included.
final _arabicRuns = RegExp(r'[\u0600-\u06FF]+(?:\s+[\u0600-\u06FF]+)*');

/// What the page shows for a role-play; the model has its own English text.
extension on TutorScene {
  IconData get icon => switch (this) {
    .bookshop => CupertinoIcons.book,
    .directions => CupertinoIcons.map,
    .newStudent => CupertinoIcons.person_2,
    .doctor => CupertinoIcons.bandage,
  };

  String get title => switch (this) {
    .bookshop => Words.sceneBookshop.str,
    .directions => Words.sceneDirections.str,
    .newStudent => Words.sceneNewStudent.str,
    .doctor => Words.sceneDoctor.str,
  };

  String get goalText => switch (this) {
    .bookshop => Words.sceneBookshopGoal.str,
    .directions => Words.sceneDirectionsGoal.str,
    .newStudent => Words.sceneNewStudentGoal.str,
    .doctor => Words.sceneDoctorGoal.str,
  };
}

/// The goal of the role-play, always in sight above the chat.
class _Goal extends StatelessWidget {
  final TutorScene scene;

  const _Goal({required this.scene});

  @override
  Widget build(BuildContext context) => Container(
    padding: const .symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: context.appColors.surface,
      borderRadius: .circular(14),
    ),
    child: Row(
      spacing: 12,
      children: [
        Icon(scene.icon, color: context.appColors.primary),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(scene.title, style: context.textStyles.headline),
              Text(
                Words.sceneGoal.tr(args: [scene.goalText]),
                style: context.textStyles.secondary,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// The first letter is Arabic.
final _arabicStart = RegExp(r'^[^A-Za-z\u0600-\u06FF]*[\u0600-\u06FF]');

final _arabicFont = GoogleFonts.notoNaskhArabic().fontFamily!;

class _Bubble extends StatelessWidget {
  final TutorMessage message;

  const _Bubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final user = message.isUser;
    // The Arabic voice reads only the Arabic parts of a mixed answer.
    final arabic = _arabicRuns
        .allMatches(message.text)
        .map((m) => m[0])
        .join('، ');
    final paragraphs = switch (message.notice) {
      TutorNotice.noAnswer => Words.tutorNoAnswer.str,
      TutorNotice.dailyLimit => Words.tutorDailyLimit.tr(
        args: ['${TutorCubit.dailyLimit}'],
      ),
      // Models sometimes write bold Markdown even when told not to.
      null => message.text.replaceAll('**', '').trim(),
    }.split('\n');
    return Align(
      alignment: user
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: const .symmetric(vertical: 4),
        constraints: BoxConstraints(
          maxWidth:
              min(MediaQuery.sizeOf(context).width, IosPage.maxContentWidth) *
              0.8,
        ),
        padding: const .symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: user ? c.primary : c.surface,
          borderRadius: .circular(18),
        ),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            // Each paragraph in its own direction: a role-play ends with an
            // Arabic goodbye and notes in the app language.
            for (final p in paragraphs)
              SizedBox(
                width: paragraphs.length > 1 ? double.infinity : null,
                child: SelectableText(
                  p,
                  // Arabic: full stops belong on the left.
                  textDirection: _arabicStart.hasMatch(p) ? .rtl : .ltr,
                  style: context.textStyles.body.copyWith(
                    color: user ? c.onPrimary : c.textPrimary,
                    height: 1.7,
                    fontFamilyFallback: [_arabicFont],
                  ),
                ),
              ),
            if (!user && arabic.isNotEmpty)
              ListenButton(arabic: arabic, size: 20),
          ],
        ),
      ),
    );
  }
}

class _Typing extends StatelessWidget {
  const _Typing();

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: Container(
      margin: const .symmetric(vertical: 4),
      padding: const .symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: context.appColors.surface,
        borderRadius: .circular(18),
      ),
      child: const CupertinoActivityIndicator(),
    ),
  );
}
