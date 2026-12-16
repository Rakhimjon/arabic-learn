//
//  word_picture.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Picture of a word from assets/images/words.
//

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WordPicture extends StatelessWidget {
  final String name;
  final double size;

  const WordPicture(this.name, {super.key, this.size = 48});

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/images/words/$name.svg',
    width: size,
    height: size,
    excludeFromSemantics: true,
  );
}
