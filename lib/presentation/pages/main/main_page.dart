//
//  main_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Shell with the iOS-style bottom tab bar; each tab keeps its own stack.
//

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainPage extends StatelessWidget {
  final StatefulNavigationShell shell;

  const MainPage({super.key, required this.shell});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: shell,
    // Rebuilt on every deck change so the review badge stays current.
    bottomNavigationBar: StreamBuilder<void>(
      stream: di<AppCache>().deckChanges,
      builder: (context, _) => _tabBar(context),
    ),
  );

  Widget _tabBar(BuildContext context) {
    final now = DateTime.now();
    final due = di<AppCache>().deck.where((c) => c.isDue(now)).length;
    return CupertinoTabBar(
      currentIndex: shell.currentIndex,
      activeColor: context.appColors.primary,
      backgroundColor: context.appColors.surface.withValues(alpha: 0.92),
      // A second tap on the current tab goes back to its first page, as on iOS.
      onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
      items: [
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.book),
          activeIcon: const Icon(CupertinoIcons.book_fill),
          label: Words.lessons.str,
        ),
        BottomNavigationBarItem(
          icon: Badge(
            isLabelVisible: due > 0,
            label: Text('$due'),
            child: const Icon(CupertinoIcons.rectangle_on_rectangle_angled),
          ),
          label: Words.review.str,
        ),
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.chat_bubble_2),
          activeIcon: const Icon(CupertinoIcons.chat_bubble_2_fill),
          label: Words.tutor.str,
        ),
        BottomNavigationBarItem(
          icon: const Icon(CupertinoIcons.gear),
          activeIcon: const Icon(CupertinoIcons.gear_solid),
          label: Words.settings.str,
        ),
      ],
    );
  }
}
