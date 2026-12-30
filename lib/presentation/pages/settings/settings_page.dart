//
//  settings_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Appearance, language, progress reset and version, as an iOS form.
//

import 'package:arabic_learn/application/device_info/device_info_cubit.dart';
import 'package:arabic_learn/application/theme/theme_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/sync/sync_service.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../widgets/ios_page.dart';
import 'widgets/sync_section.dart';
import 'widgets/voice_section.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state.themeMode;
    final info = context.watch<DeviceInfoCubit>().state.projectInfo;
    return IosPage(
      title: Words.settings.str,
      slivers: [
        SliverList.list(
          children: [
            CupertinoListSection.insetGrouped(
              header: SectionHeader(Words.appearance.str),
              children: [
                _Segmented<ThemeMode>(
                  value: themeMode,
                  items: {
                    ThemeMode.system: (
                      CupertinoIcons.circle_lefthalf_fill,
                      Words.system.str,
                    ),
                    ThemeMode.light: (CupertinoIcons.sun_max, Words.light.str),
                    ThemeMode.dark: (CupertinoIcons.moon, Words.dark.str),
                  },
                  onChanged: context.read<ThemeCubit>().change,
                ),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: SectionHeader(Words.language.str),
              children: [
                _Segmented<Locale>(
                  value: context.locale,
                  items: {
                    for (final l in context.supportedLocales)
                      l: (null, l.languageCode.tr()),
                  },
                  onChanged: context.setLocale,
                ),
              ],
            ),
            const VoiceSection(),
            const SyncSection(),
            CupertinoListSection.insetGrouped(
              header: SectionHeader(Words.progress.str),
              footer: SectionFooter(Words.progressFooter.str),
              children: [
                CupertinoListTile(
                  title: Text(
                    Words.resetProgress.str,
                    style: TextStyle(
                      color: CupertinoColors.systemRed.resolveFrom(context),
                    ),
                  ),
                  onTap: () => _confirmReset(context),
                ),
              ],
            ),
            CupertinoListSection.insetGrouped(
              header: SectionHeader(Words.about.str),
              children: [
                CupertinoListTile(
                  title: Text(Words.version.str),
                  additionalInfo: Text(info.version),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// iOS confirmation sheet; nothing is deleted until "Reset" is tapped.
  void _confirmReset(BuildContext context) => showCupertinoModalPopup<void>(
    context: context,
    builder: (context) => CupertinoActionSheet(
      title: Text(Words.resetConfirm.str),
      message: Text(Words.resetDesc.str),
      actions: [
        CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () {
            Navigator.pop(context);
            di<SyncService>().resetProgress();
          },
          child: Text(Words.reset.str),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        isDefaultAction: true,
        onPressed: () => Navigator.pop(context),
        child: Text(Words.cancel.str),
      ),
    ),
  );
}

/// Full width iOS segmented control inside a list row.
class _Segmented<T extends Object> extends StatelessWidget {
  final T value;
  final Map<T, (IconData?, String)> items;
  final ValueChanged<T> onChanged;

  const _Segmented({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .symmetric(horizontal: 16, vertical: 10),
    child: SizedBox(
      width: double.infinity,
      // One size for every text setting, as on iOS.
      child: MediaQuery.withNoTextScaling(
        child: CupertinoSlidingSegmentedControl<T>(
          groupValue: value,
          onValueChanged: (v) => v == null ? null : onChanged(v),
          children: {
            for (final e in items.entries)
              e.key: Padding(
                padding: const .symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    if (e.value.$1 != null) ...[
                      Icon(e.value.$1, size: 16),
                      const SizedBox(width: 4),
                    ],
                    Flexible(child: Text(e.value.$2, overflow: .ellipsis)),
                  ],
                ),
              ),
          },
        ),
      ),
    ),
  );
}
