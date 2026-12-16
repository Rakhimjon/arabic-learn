import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:flutter/material.dart';

import '../../../widgets/arabic_text.dart';
import '../../../widgets/listen_button.dart';

/// Arabic word or sentence, its meaning, and a Listen button.
class PhraseTile extends StatelessWidget {
  final String arabic;
  final String meaning;

  const PhraseTile({super.key, required this.arabic, required this.meaning});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .symmetric(vertical: 4),
    child: Row(
      children: [
        ListenButton(arabic: arabic),
        Expanded(child: Text(meaning, style: context.textStyles.secondary)),
        const SizedBox(width: 12),
        Flexible(flex: 2, child: ArabicText(arabic)),
      ],
    ),
  );
}
