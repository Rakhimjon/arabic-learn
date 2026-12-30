//
//  history_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  What the learner practised on each day, newest day first.
//

import 'package:arabic_learn/application/var_status.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/course_model.dart';
import 'package:arabic_learn/domain/models/content/minute_model.dart';
import 'package:arabic_learn/domain/models/progress/history.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';
import '../../widgets/ios_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<CourseModel> _courses = const [];
  List<MinuteModel> _texts = const [];
  var _status = VarStatus.loading();

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// Only names for the rows: the lesson files are not needed.
  Future<void> _load() async {
    final content = di<ContentFacade>();
    final courses = await content.courses();
    final texts = await content.minutes();
    if (!mounted) return;
    setState(() {
      _status = VarStatus.success();
      courses.fold((e) => _status = VarStatus.fail('$e'), (v) => _courses = v);
      texts.fold((e) => _status = VarStatus.fail('$e'), (v) => _texts = v);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cache = di<AppCache>();
    return IosPage(
      title: Words.history.str,
      largeTitle: false,
      status: _status,
      onRetry: _load,
      slivers: [
        // This page stays open while the learner practises in another tab.
        StreamBuilder<void>(
          stream: cache.progressChanges,
          builder: (context, _) {
            final days = cache.history;
            if (days.isEmpty) {
              return const SliverFillRemaining(
                hasScrollBody: false,
                child: _Empty(),
              );
            }
            return SliverList.builder(
              itemCount: days.length,
              itemBuilder: (context, i) => _day(context, days, i),
            );
          },
        ),
      ],
    );
  }

  Widget _day(BuildContext context, List<HistoryDay> days, int i) =>
      CupertinoListSection.insetGrouped(
        header: SectionHeader(
          DateFormat.yMMMMEEEEd(
            context.locale.languageCode,
          ).format(days[i].day),
        ),
        children: [
          if (days[i].items.isEmpty)
            CupertinoListTile(
              leading: const Icon(CupertinoIcons.checkmark_circle),
              title: Text(Words.historyPractised.str),
            ),
          for (final item in days[i].items)
            _row(context, item, repeat: needsRepeat(days, i, item)),
        ],
      );

  Widget _row(BuildContext context, HistoryItem item, {required bool repeat}) {
    final text = _texts.where((t) => t.id == item.lessonId).firstOrNull;
    final (icon, title) = switch (item.kind) {
      .quiz when text != null => (
        CupertinoIcons.headphones,
        Words.minuteArabic,
      ),
      .quiz => (CupertinoIcons.checkmark_seal, Words.quiz),
      .listening => (CupertinoIcons.ear, Words.listeningPractice),
      .notebook => (CupertinoIcons.pencil, Words.notebookTask),
      .typing => (CupertinoIcons.keyboard, Words.typingTask),
      .review => (CupertinoIcons.rectangle_on_rectangle_angled, Words.review),
      .speak => (CupertinoIcons.mic, Words.speak),
      .tutor => (CupertinoIcons.chat_bubble_2, Words.tutor),
    };
    final place =
        text?.topicIn(context.locale.languageCode) ?? _lesson(item.lessonId);
    return CupertinoListTile(
      leading: Icon(icon),
      title: Text(title.str, maxLines: 3),
      subtitle: place == null ? null : Text(place, maxLines: 3),
      additionalInfo: Column(
        crossAxisAlignment: .end,
        children: [
          Text(
            item.kind.isPercent
                ? '${item.value}%'
                : (item.kind == .review
                          ? Words.historyCards
                          : Words.notebookTimes)
                      .tr(args: ['${item.value}']),
          ),
          if (repeat)
            Text(
              Words.historyRepeat.str,
              style: TextStyle(fontSize: 12, color: context.appColors.error),
            ),
        ],
      ),
      trailing: place == null ? null : const CupertinoListTileChevron(),
      onTap: place == null
          ? null
          : () => context.push(
              text == null
                  ? RoutesPath.lessonOf(item.lessonId!)
                  : RoutesPath.minuteOf(text.id),
            ),
    );
  }

  /// "Madinah Book 1 · Lesson 3"; null without a lesson.
  String? _lesson(int? id) {
    final course = _courses
        .where((c) => id != null && c.hasLesson(id))
        .firstOrNull;
    if (course == null) return null;
    final number = id! - course.firstId + 1;
    return '${course.title} · ${Words.lessonNumber.tr(args: ['$number'])}';
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const .all(32),
      child: Column(
        mainAxisSize: .min,
        children: [
          Icon(
            CupertinoIcons.calendar,
            size: 56,
            color: context.appColors.hint,
          ),
          const SizedBox(height: 16),
          Text(Words.historyEmpty.str, style: context.textStyles.pageTitle),
          const SizedBox(height: 8),
          Text(
            Words.historyEmptyDesc.str,
            textAlign: .center,
            style: context.textStyles.secondary,
          ),
        ],
      ),
    ),
  );
}
