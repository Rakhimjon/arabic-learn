//
//  settings_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Language and appearance.
//

import 'package:arabic_learn/application/device_info/device_info_cubit.dart';
import 'package:arabic_learn/application/theme/theme_cubit.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state.themeMode;
    final info = context.watch<DeviceInfoCubit>().state.projectInfo;
    return Scaffold(
      appBar: AppBar(title: Text(Words.settings.str)),
      body: ListView(
        padding: const .all(16),
        children: [
          Text(Words.language.str),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: [
              for (final l in context.supportedLocales)
                ButtonSegment(
                  value: l.languageCode,
                  label: Text(l.languageCode.tr()),
                ),
            ],
            selected: {context.locale.languageCode},
            onSelectionChanged: (s) => context.setLocale(
              context.supportedLocales.firstWhere(
                (l) => l.languageCode == s.first,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(Words.appearance.str),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(value: .system, label: Text(Words.system.str)),
              ButtonSegment(value: .light, label: Text(Words.light.str)),
              ButtonSegment(value: .dark, label: Text(Words.dark.str)),
            ],
            selected: {themeMode},
            onSelectionChanged: (s) =>
                context.read<ThemeCubit>().change(s.first),
          ),
          const SizedBox(height: 32),
          Center(child: Text('${Words.appVersion.str} ${info.version}')),
        ],
      ),
    );
  }
}
