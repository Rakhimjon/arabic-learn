//
//  ios_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  iOS page: grouped background and a large or inline navigation bar.
//

import 'package:arabic_learn/application/var_status.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:flutter/cupertino.dart';

import 'status_view.dart';

class IosPage extends StatelessWidget {
  final String title;

  /// Large title that shrinks on scroll (top level pages); inline otherwise.
  final bool largeTitle;
  final Widget? leading;
  final Widget? trailing;

  /// Shown instead of [slivers] while loading or after an error.
  final VarStatus? status;
  final VoidCallback? onRetry;
  final List<Widget> slivers;

  const IosPage({
    super.key,
    required this.title,
    this.largeTitle = true,
    this.leading,
    this.trailing,
    this.status,
    this.onRetry,
    required this.slivers,
  });

  @override
  Widget build(BuildContext context) {
    final ready = status == null || status!.isSuccess;
    final body = [
      if (ready)
        ...slivers
      else
        SliverFillRemaining(
          hasScrollBody: false,
          child: StatusView(
            status: status!,
            onRetry: onRetry ?? () {},
            builder: (_) => const SizedBox(),
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
    return CupertinoPageScaffold(
      backgroundColor: context.appColors.scaffoldBackground,
      navigationBar: largeTitle
          ? null
          : CupertinoNavigationBar(
              middle: Text(title),
              leading: leading,
              trailing: trailing,
            ),
      // Builder: the scaffold adds the translucent bar's height to the top
      // padding only below itself.
      child: Builder(
        builder: (context) => CustomScrollView(
          slivers: [
            if (largeTitle)
              CupertinoSliverNavigationBar(
                // In landscape Flutter keeps the first title as the middle one;
                // a new key rebuilds the bar when the title arrives after loading.
                key: ValueKey(title),
                largeTitle: Text(title),
                leading: leading,
                trailing: trailing,
              )
            else
              SliverToBoxAdapter(
                child: SizedBox(height: MediaQuery.paddingOf(context).top),
              ),
            ...body,
          ],
        ),
      ),
    );
  }
}

/// iOS grouped list section header: small, grey, upper case.
class SectionHeader extends StatelessWidget {
  final String text;

  const SectionHeader(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: TextStyle(
      fontSize: 13,
      fontWeight: .w400,
      color: context.appColors.textSecondary,
    ),
  );
}

/// iOS grouped list section footer: small grey note.
class SectionFooter extends StatelessWidget {
  final String text;

  const SectionFooter(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(fontSize: 13, color: context.appColors.textSecondary),
  );
}
