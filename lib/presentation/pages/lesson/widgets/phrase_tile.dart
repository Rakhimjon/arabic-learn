import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:flutter/cupertino.dart';

import '../../../widgets/arabic_text.dart';
import '../../../widgets/listen_button.dart';
import '../../../widgets/word_picture.dart';

/// Listen button, then the Arabic with its meaning under it, right aligned
/// as in the iOS app; a picture when the word has one. The plural has its own
/// listen button: broken plurals sound very different from the singular.
class PhraseTile extends StatelessWidget {
  final String arabic;
  final String meaning;
  final String? plural;
  final String? image;

  const PhraseTile({
    super.key,
    required this.arabic,
    required this.meaning,
    this.plural,
    this.image,
  });

  @override
  // One element per word for a screen reader, not the whole list as one.
  Widget build(BuildContext context) => Semantics(
    container: true,
    child: Padding(
      padding: const .fromLTRB(8, 6, 16, 6),
      child: Row(
        children: [
          ListenButton(arabic: arabic),
          Expanded(
            child: Column(
              crossAxisAlignment: .end,
              children: [
                ArabicText(arabic, size: 26),
                if (plural != null)
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: .center,
                    alignment: .end,
                    children: [
                      ListenButton(arabic: plural!, size: 18),
                      Text(
                        Words.plural.str,
                        style: context.textStyles.secondary,
                      ),
                      ArabicText(plural!, size: 20),
                    ],
                  ),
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
    ),
  );
}
