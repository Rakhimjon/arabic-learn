//
//  sync_section.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 18.12.2026.
//
//  Sign in with Google or Apple so progress is the same on every device.
//

import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/infrastructure/services/sync/sync_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../../../widgets/ios_page.dart';

class SyncSection extends StatelessWidget {
  const SyncSection({super.key});

  /// Apple sign-in needs an Apple device or the web.
  static bool get _apple =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.macOS;

  @override
  Widget build(BuildContext context) {
    final sync = di<SyncService>();
    return StreamBuilder<User?>(
      stream: sync.user,
      initialData: sync.currentUser,
      builder: (context, snap) {
        final user = snap.data;
        return CupertinoListSection.insetGrouped(
          header: SectionHeader(Words.sync.str),
          footer: SectionFooter(Words.syncFooter.str),
          children: user == null
              ? [
                  _SignInTile(
                    icon: CupertinoIcons.person_crop_circle_badge_plus,
                    title: Words.signInGoogle.str,
                    onTap: sync.signInWithGoogle,
                  ),
                  if (_apple)
                    _SignInTile(
                      icon: CupertinoIcons.person_crop_circle_fill,
                      title: Words.signInApple.str,
                      onTap: sync.signInWithApple,
                    ),
                ]
              : [
                  CupertinoListTile(
                    leading: const Icon(CupertinoIcons.cloud_fill),
                    title: Text(user.displayName ?? user.email ?? ''),
                    subtitle: user.email == null ? null : Text(user.email!),
                  ),
                  CupertinoListTile(
                    title: Text(
                      Words.signOut.str,
                      style: TextStyle(
                        color: CupertinoColors.systemRed.resolveFrom(context),
                      ),
                    ),
                    onTap: sync.signOut,
                  ),
                ],
        );
      },
    );
  }
}

class _SignInTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Future<void> Function() onTap;

  const _SignInTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => CupertinoListTile(
    leading: Icon(icon),
    title: Text(title),
    trailing: const CupertinoListTileChevron(),
    onTap: () async {
      try {
        await onTap();
      } on FirebaseAuthException catch (e) {
        // Closing the sign-in window is not an error worth showing.
        if (e.code == 'canceled' || e.code == 'popup-closed-by-user') return;
        if (context.mounted) _showError(context, e.message ?? e.code);
      }
    },
  );

  void _showError(BuildContext context, String message) =>
      showCupertinoDialog<void>(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(Words.happenError.str),
          content: Text(message),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(context),
              child: Text(Words.close.str),
            ),
          ],
        ),
      );
}
