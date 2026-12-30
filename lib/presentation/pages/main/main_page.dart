//
//  main_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Shell with the iOS-style bottom tab bar, or a sidebar on wide windows;
//  each tab keeps its own stack.
//

import 'package:arabic_learn/common/extensions/mediaquery_extensions.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/models/progress/progress.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainPage extends StatefulWidget {
  final StatefulNavigationShell shell;

  const MainPage({super.key, required this.shell});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  StatefulNavigationShell get shell => widget.shell;

  /// The app can sleep in the background for days.
  late final AppLifecycleListener _lifecycle;
  var _day = Progress.dayKey(DateTime.now());

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _onResume);
  }

  void _onResume() {
    final today = Progress.dayKey(DateTime.now());
    if (today == _day) return;
    _day = today;
    di<AppCache>().announceNewDay();
  }

  @override
  void didUpdateWidget(MainPage old) {
    super.didUpdateWidget(old);
    // The old tab stays alive, and its sound with it.
    if (old.shell.currentIndex != shell.currentIndex) {
      di<SpeechService>().stop();
    }
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  // Rebuilt on every deck change so the review badge stays current.
  Widget build(BuildContext context) => StreamBuilder<void>(
    stream: di<AppCache>().deckChanges,
    builder: (context, _) {
      final tabs = _tabs();
      // Wide web and desktop windows: sidebar, as web users expect.
      if (context.isDesktop) {
        return Scaffold(
          body: Row(
            children: [
              _Sidebar(shell: shell, tabs: tabs, onTap: _go),
              VerticalDivider(width: 0.5, color: context.appColors.divider),
              Expanded(child: shell),
            ],
          ),
        );
      }
      return Scaffold(
        body: shell,
        // Tab names keep their size, as on iOS: larger ones cover the icons.
        bottomNavigationBar: MediaQuery.withNoTextScaling(
          child: CupertinoTabBar(
            currentIndex: shell.currentIndex,
            activeColor: context.appColors.primary,
            backgroundColor: context.appColors.surface.withValues(alpha: 0.92),
            onTap: _go,
            items: [
              for (final t in tabs)
                BottomNavigationBarItem(
                  icon: t.icon,
                  activeIcon: t.activeIcon,
                  label: t.label,
                ),
            ],
          ),
        ),
      );
    },
  );

  // A second tap on the current tab goes back to its first page, as on iOS.
  void _go(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  List<_Tab> _tabs() {
    final now = DateTime.now();
    final due = di<AppCache>().dueCards(now).length;
    return [
      _Tab(
        const Icon(CupertinoIcons.book),
        const Icon(CupertinoIcons.book_fill),
        Words.lessons.str,
      ),
      _Tab(
        Badge(
          isLabelVisible: due > 0,
          label: Text('$due'),
          child: const Icon(CupertinoIcons.rectangle_on_rectangle_angled),
        ),
        null,
        Words.review.str,
      ),
      _Tab(
        const Icon(CupertinoIcons.mic),
        const Icon(CupertinoIcons.mic_fill),
        Words.speak.str,
      ),
      _Tab(
        const Icon(CupertinoIcons.chat_bubble_2),
        const Icon(CupertinoIcons.chat_bubble_2_fill),
        Words.tutor.str,
      ),
      _Tab(
        const Icon(CupertinoIcons.gear),
        const Icon(CupertinoIcons.gear_solid),
        Words.settings.str,
      ),
    ];
  }
}

class _Tab {
  final Widget icon;
  final Widget? activeIcon;
  final String label;

  const _Tab(this.icon, this.activeIcon, this.label);
}

/// Left navigation for wide windows; ListTile gives hover, click cursor
/// and keyboard focus for free.
class _Sidebar extends StatelessWidget {
  final StatefulNavigationShell shell;
  final List<_Tab> tabs;
  final ValueChanged<int> onTap;

  const _Sidebar({
    required this.shell,
    required this.tabs,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Container(
      width: 240,
      color: c.surface,
      child: SafeArea(
        right: false,
        child: ListView(
          padding: const .all(12),
          children: [
            for (final (i, t) in tabs.indexed)
              Padding(
                padding: const .only(bottom: 4),
                child: ListTile(
                  selected: i == shell.currentIndex,
                  selectedColor: c.primary,
                  selectedTileColor: c.primary.withValues(alpha: 0.12),
                  iconColor: c.textSecondary,
                  textColor: c.textPrimary,
                  shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                  leading: i == shell.currentIndex
                      ? (t.activeIcon ?? t.icon)
                      : t.icon,
                  title: Text(t.label),
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
