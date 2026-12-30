//
//  minute_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 23.12.2026.
//
//  One-minute listening: hear the text without reading it, then follow it
//  sentence by sentence, then answer a few questions.
//

import 'package:arabic_learn/application/var_status.dart';
import 'package:arabic_learn/common/extensions/mediaquery_extensions.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/content/minute_model.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/semantics.dart';

import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../tutor/tutor_page.dart' show LinearProgressBar;

enum _Show { nothing, arabic, translation }

class MinutePage extends StatefulWidget {
  final int id;

  const MinutePage({super.key, required this.id});

  @override
  State<MinutePage> createState() => _MinutePageState();
}

class _MinutePageState extends State<MinutePage> {
  /// Time to take a sentence in before the next one starts.
  static const _pause = Duration(seconds: 1);

  final _speech = di<SpeechService>();
  MinuteModel? _text;
  var _status = VarStatus.loading();
  var _show = _Show.nothing;
  var _slow = false;

  /// Sentence being spoken; null when silent.
  int? _line;

  /// Grows on every play and stop, so an older run knows it is over.
  var _run = 0;

  /// On the sentence being spoken, to keep it on screen.
  final _lineKey = GlobalKey();

  /// Picked option per question.
  final _picked = <int, int>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await di<ContentFacade>().minutes();
    if (!mounted) return;
    setState(() {
      _text = result
          .getOrElse(() => const [])
          .where((t) => t.id == widget.id)
          .firstOrNull;
      _status = _text == null
          ? VarStatus.fail('Text ${widget.id} not found')
          : VarStatus.success();
    });
  }

  @override
  void dispose() {
    _run++;
    _speech.stop();
    super.dispose();
  }

  /// Speaks the whole text, or only sentence [only].
  Future<void> _play({int? only}) async {
    final run = ++_run;
    if (!await _speech.prepare()) {
      if (mounted) await showNoArabicVoice(context);
      return;
    }
    final lines = _text!.lines;
    for (var i = only ?? 0; i < (only == null ? lines.length : only + 1); i++) {
      if (run != _run) return;
      setState(() => _line = i);
      if (only == null) WidgetsBinding.instance.addPostFrameCallback(_follow);
      await _speech.speak(lines[i].arabic, slower: _slow);
      if (run == _run && only == null) await Future.delayed(_pause);
    }
    if (run == _run) setState(() => _line = null);
  }

  void _follow(Duration _) {
    final line = _lineKey.currentContext;
    if (line == null) return;
    Scrollable.ensureVisible(
      line,
      alignment: 0.5,
      duration: const Duration(milliseconds: 300),
    );
  }

  void _stop() {
    _run++;
    _speech.stop();
    setState(() => _line = null);
  }

  void _answer(int question, int option) {
    if (_picked.containsKey(question)) return;
    setState(() => _picked[question] = option);
    final quiz = _text!.quiz;
    final q = quiz[question];
    final options = context.locale.languageCode == 'uz'
        ? q.optionsUz!
        : q.options;
    // The result shows only as an icon: say it to a screen reader user.
    SemanticsService.sendAnnouncement(
      View.of(context),
      option == q.answerIndex
          ? Words.correct.str
          : Words.rightAnswerIs.tr(args: [options[q.answerIndex]]),
      .ltr,
    );
    if (_picked.length < quiz.length) return;
    final right = _picked.entries
        .where((e) => quiz[e.key].answerIndex == e.value)
        .length;
    di<AppCache>().saveLessonScore(
      widget.id,
      (right * 100 / quiz.length).round(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = _text;
    final lang = context.locale.languageCode;
    return IosPage(
      largeTitle: false,
      title: text?.topicIn(lang) ?? '',
      status: _status,
      onRetry: _load,
      slivers: [
        if (text != null)
          SliverList.list(
            children: [
              _player(text),
              if (_show != _Show.nothing) _lines(text, lang),
              Padding(
                padding: const .fromLTRB(20, 16, 20, 0),
                child: SectionHeader(Words.questions.str),
              ),
              for (final (i, q) in text.quiz.indexed)
                _Question(
                  question: q,
                  lang: lang,
                  picked: _picked[i],
                  onPick: (option) => _answer(i, option),
                ),
            ],
          ),
      ],
    );
  }

  Widget _player(MinuteModel text) {
    final line = _line;
    final play = CupertinoButton.filled(
      onPressed: line == null ? _play : _stop,
      child: Row(
        mainAxisAlignment: .center,
        children: [
          Icon(
            line == null ? CupertinoIcons.play_fill : CupertinoIcons.stop_fill,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(line == null ? Words.listen.str : Words.stop.str),
          ),
        ],
      ),
    );
    // Merged: the switch takes its name from the text.
    final slow = MergeSemantics(
      child: Row(
        mainAxisAlignment: .center,
        mainAxisSize: .min,
        children: [
          Text(Words.slow.str),
          const SizedBox(width: 6),
          // Takes effect from the next sentence.
          CupertinoSwitch(
            value: _slow,
            onChanged: (v) => setState(() => _slow = v),
          ),
        ],
      ),
    );
    return CupertinoListSection.insetGrouped(
      footer: SectionFooter(Words.minuteHint.str),
      children: [
        Padding(
          padding: const .all(16),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Text(
                text.title,
                textAlign: .center,
                textDirection: .rtl,
                style: context.textStyles.arabic(size: 32),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: .circular(3),
                child: LinearProgressBar(
                  value: line == null ? 0 : (line + 1) / text.lines.length,
                ),
              ),
              const SizedBox(height: 12),
              // Large text: one under the other.
              if (context.isLargeText) ...[
                play,
                const SizedBox(height: 12),
                slow,
              ] else
                Row(
                  children: [
                    Expanded(child: play),
                    const SizedBox(width: 16),
                    slow,
                  ],
                ),
              const SizedBox(height: 16),
              CupertinoSlidingSegmentedControl<_Show>(
                groupValue: _show,
                onValueChanged: (v) => setState(() => _show = v!),
                children: {
                  _Show.nothing: Text(Words.textHidden.str),
                  _Show.arabic: Text(Words.bookText.str),
                  _Show.translation: Text(Words.textTranslated.str),
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _lines(MinuteModel text, String lang) =>
      CupertinoListSection.insetGrouped(
        children: [
          for (final (i, l) in text.lines.indexed)
            CupertinoButton(
              key: i == _line ? _lineKey : null,
              padding: const .symmetric(horizontal: 16, vertical: 10),
              borderRadius: .zero,
              color: i == _line
                  ? context.appColors.primary.withValues(alpha: 0.14)
                  : null,
              onPressed: () => _play(only: i),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    ArabicText(l.arabic, size: 26),
                    if (_show == _Show.translation)
                      Text(
                        l.meaningIn(lang),
                        style: context.textStyles.secondary,
                      ),
                  ],
                ),
              ),
            ),
        ],
      );
}

/// A question with its options; the right one turns green once answered.
class _Question extends StatelessWidget {
  final QuizQuestionModel question;
  final String lang;
  final int? picked;
  final ValueChanged<int> onPick;

  const _Question({
    required this.question,
    required this.lang,
    required this.picked,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final uz = lang == 'uz';
    final options = uz ? question.optionsUz! : question.options;
    return CupertinoListSection.insetGrouped(
      header: Text(
        uz ? question.questionUz! : question.question,
        style: context.textStyles.headline,
      ),
      children: [
        for (final (i, option) in options.indexed)
          CupertinoListTile(
            title: Text(option, maxLines: 4),
            trailing: picked == null
                ? null
                : i == question.answerIndex
                ? Icon(
                    CupertinoIcons.checkmark_circle_fill,
                    color: context.appColors.success,
                    semanticLabel: Words.correct.str,
                  )
                : i == picked
                ? Icon(
                    CupertinoIcons.xmark_circle_fill,
                    color: context.appColors.error,
                    semanticLabel: Words.wrong.str,
                  )
                : null,
            onTap: picked == null ? () => onPick(i) : null,
          ),
      ],
    );
  }
}
