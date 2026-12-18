//
//  speak_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Speak tab: say the words and sentences of the last opened lesson, one
//  card at a time. Listen first, tap the mic, see how much was heard.
//

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';
import '../../widgets/arabic_text.dart';
import '../../widgets/ios_page.dart';
import '../../widgets/listen_button.dart';
import '../../widgets/motion.dart';
import '../quiz/widgets/speak_write.dart';
import '../tutor/tutor_page.dart' show LinearProgressBar;

/// One thing to say: Arabic and its meaning.
typedef _Line = ({String arabic, String meaning});

class SpeakPage extends StatefulWidget {
  const SpeakPage({super.key});

  @override
  State<SpeakPage> createState() => _SpeakPageState();
}

class _SpeakPageState extends State<SpeakPage> {
  final _cache = di<AppCache>();
  int? _lessonId;
  int? _number;
  List<_Line> _lines = const [];
  var _index = 0;

  /// Share heard per line, kept while the lesson stays the same.
  final _scores = <int, double>{};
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

  Future<void> _load() async {
    final id = _cache.lastLessonId ?? 1;
    if (id == _lessonId) return;
    _lessonId = id;
    final lang = context.locale.languageCode;
    final result = await di<ContentFacade>().lesson(id);
    if (!mounted) return;
    result.fold((_) {}, (lesson) {
      setState(() {
        _number = lesson.number;
        // Words first, then the sentences that use them.
        _lines = [
          for (final w in lesson.words)
            (arabic: w.arabic, meaning: w.meaningIn(lang)),
          for (final e in lesson.examples)
            (arabic: e.arabic, meaning: e.meaningIn(lang)),
        ];
        _index = 0;
        _scores.clear();
      });
    });
  }

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_onRoute);
    super.dispose();
  }

  void _move(int by) => setState(() => _index += by);

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final line = _lines.isEmpty ? null : _lines[_index];
    final score = _scores[_index];
    return IosPage(
      title: Words.speak.str,
      slivers: [
        SliverPadding(
          padding: const .all(20),
          sliver: SliverToBoxAdapter(
            child: line == null
                ? const Center(child: CupertinoActivityIndicator())
                : Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Text(
                        Words.speakFromLesson.tr(args: ['$_number']),
                        style: context.textStyles.secondary,
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: .circular(2),
                        child: LinearProgressBar(
                          value: (_index + 1) / _lines.length,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SlideSwitcher(
                        child: Container(
                          key: ValueKey(_index),
                          padding: const .all(20),
                          decoration: BoxDecoration(
                            color: c.surface,
                            borderRadius: .circular(18),
                          ),
                          child: Column(
                            children: [
                              ArabicText(line.arabic, size: 40),
                              const SizedBox(height: 6),
                              Text(
                                line.meaning,
                                textAlign: .center,
                                style: context.textStyles.secondary,
                              ),
                              ListenButton(arabic: line.arabic, size: 30),
                              Speaker(
                                key: ValueKey('mic$_index'),
                                target: line.arabic,
                                onHeard: (m) =>
                                    setState(() => _scores[_index] = m),
                              ),
                              if (score != null) _Score(match: score),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CupertinoButton(
                              onPressed: _index > 0 ? () => _move(-1) : null,
                              child: Text(Words.previous.str),
                            ),
                          ),
                          Expanded(
                            child: CupertinoButton.filled(
                              onPressed: _index < _lines.length - 1
                                  ? () => _move(1)
                                  : null,
                              child: Text(Words.next.str),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        Words.speakOtherLesson.str,
                        textAlign: .center,
                        style: context.textStyles.secondary.copyWith(
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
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
