import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:flutter/material.dart';

/// Arabic always reads right to left, even inside an Uzbek or English UI.
class ArabicText extends StatelessWidget {
  final String text;
  final double size;

  const ArabicText(this.text, {super.key, this.size = 22});

  @override
  Widget build(BuildContext context) => Text(
    text,
    textDirection: .rtl,
    textAlign: .right,
    style: context.textStyles.arabic(size: size),
  );
}
