import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .only(top: 24, bottom: 8),
    child: Text(text, style: context.textStyles.pageTitle),
  );
}
