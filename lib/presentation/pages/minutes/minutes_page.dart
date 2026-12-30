//
//  minutes_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 23.12.2026.
//
//  List of the one-minute listening texts, grouped by level.
//

import 'package:arabic_learn/application/var_status.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/minute_model.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../routes/routes_path.dart';
import '../../widgets/ios_page.dart';

class MinutesPage extends StatefulWidget {
  const MinutesPage({super.key});

  @override
  State<MinutesPage> createState() => _MinutesPageState();
}

class _MinutesPageState extends State<MinutesPage> {
  List<MinuteModel> _texts = const [];
  var _status = VarStatus.loading();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final result = await di<ContentFacade>().minutes();
    if (!mounted) return;
    setState(
      () => result.fold((e) => _status = VarStatus.fail('$e'), (texts) {
        _texts = texts;
        _status = VarStatus.success();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cache = di<AppCache>();
    final lang = context.locale.languageCode;
    return IosPage(
      title: Words.minuteArabic.str,
      largeTitle: false,
      status: _status,
      onRetry: _load,
      slivers: [
        // Scores change on the text's own page.
        StreamBuilder<void>(
          stream: cache.progressChanges,
          builder: (context, _) => SliverList.list(
            children: [
              for (final level in {for (final t in _texts) t.level})
                CupertinoListSection.insetGrouped(
                  header: SectionHeader(Words.minuteLevel.tr(args: ['$level'])),
                  children: [
                    for (final t in _texts.where((t) => t.level == level))
                      CupertinoListTile(
                        padding: const .symmetric(horizontal: 16, vertical: 8),
                        title: Text(t.topicIn(lang), maxLines: 3),
                        subtitle: Text(
                          t.title,
                          style: context.textStyles.arabic(size: 18),
                        ),
                        additionalInfo: cache.lessonScore(t.id) == null
                            ? null
                            : Text('${cache.lessonScore(t.id)}%'),
                        trailing: const CupertinoListTileChevron(),
                        onTap: () => context.push(RoutesPath.minuteOf(t.id)),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
