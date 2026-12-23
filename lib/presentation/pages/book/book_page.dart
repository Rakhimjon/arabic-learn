//
//  book_page.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 23.12.2026.
//
//  The lesson's pages from the printed book: text, English key and answers.
//  Tap a page to zoom.
//

import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:arabic_learn/di.dart';
import 'package:arabic_learn/domain/facades/content_facade.dart';
import 'package:arabic_learn/domain/models/content/book_pages_model.dart';
import 'package:flutter/cupertino.dart';

import '../../widgets/ios_page.dart';

class BookPage extends StatefulWidget {
  final int lessonId;

  const BookPage({super.key, required this.lessonId});

  @override
  State<BookPage> createState() => _BookPageState();
}

class _BookPageState extends State<BookPage> {
  BookPagesModel? _pages;
  var _part = 0;

  @override
  void initState() {
    super.initState();
    di<ContentFacade>().bookPages(widget.lessonId).then((result) {
      if (mounted) setState(() => _pages = result.getOrElse(() => null));
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = _pages;
    final parts = [
      if (pages != null) ...[
        (Words.bookText.str, pages.images(pages.text)),
        (Words.bookKey.str, pages.images(pages.key)),
        (Words.bookAnswers.str, pages.images(pages.answers)),
      ],
    ].where((p) => p.$2.isNotEmpty).toList();
    final images = parts.isEmpty ? const <String>[] : parts[_part].$2;
    return CupertinoPageScaffold(
      backgroundColor: context.appColors.scaffoldBackground,
      navigationBar: CupertinoNavigationBar(middle: Text(Words.bookPages.str)),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: IosPage.maxContentWidth,
            ),
            child: Column(
              children: [
                if (parts.length > 1)
                  Padding(
                    padding: const .symmetric(horizontal: 16, vertical: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: CupertinoSlidingSegmentedControl<int>(
                        groupValue: _part,
                        onValueChanged: (v) => setState(() => _part = v!),
                        children: {
                          for (final (i, part) in parts.indexed)
                            i: Text(part.$1),
                        },
                      ),
                    ),
                  ),
                Expanded(
                  child: ListView.separated(
                    // A new key starts every part from its first page.
                    key: ValueKey(_part),
                    padding: .only(
                      bottom: MediaQuery.paddingOf(context).bottom + 16,
                    ),
                    itemCount: images.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        CupertinoPageRoute<void>(
                          fullscreenDialog: true,
                          builder: (_) => _ZoomPage(image: images[i]),
                        ),
                      ),
                      child: _Scan(images[i], label: '${i + 1}'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One scanned page. All scans are US Letter, so the height is known before
/// the image loads and the list does not jump.
class _Scan extends StatelessWidget {
  final String image;
  final String? label;

  const _Scan(this.image, {this.label});

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 8.5 / 11,
    child: ColoredBox(
      color: CupertinoColors.white,
      child: Image.asset(image, semanticLabel: label),
    ),
  );
}

class _ZoomPage extends StatelessWidget {
  final String image;

  const _ZoomPage({required this.image});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    backgroundColor: context.appColors.scaffoldBackground,
    navigationBar: const CupertinoNavigationBar(),
    child: SafeArea(
      child: InteractiveViewer(maxScale: 5, child: Center(child: _Scan(image))),
    ),
  );
}
