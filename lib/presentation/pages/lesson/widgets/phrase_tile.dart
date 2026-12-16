import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:flutter/cupertino.dart';

import '../../../widgets/arabic_text.dart';
import '../../../widgets/listen_button.dart';
import '../../../widgets/word_picture.dart';

/// Listen button, then the Arabic with its meaning under it, right aligned
/// as in the iOS app; a picture when the word has one.
class PhraseTile extends StatelessWidget {
  final String arabic;
  final String meaning;
  final String? image;

  const PhraseTile({
    super.key,
    required this.arabic,
    required this.meaning,
    this.image,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(8, 6, 16, 6),
    child: Row(
      children: [
        ListenButton(arabic: arabic),
        Expanded(
          child: Column(
            crossAxisAlignment: .end,
            children: [
              ArabicText(arabic, size: 26),
              Text(
                meaning,
                textAlign: .right,
                style: context.textStyles.secondary,
              ),
            ],
          ),
        ),
        if (image != null) ...[
          const SizedBox(width: 12),
          WordPicture(image!, size: 52),
        ],
      ],
    ),
  );
}
