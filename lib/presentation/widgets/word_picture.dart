//
//  word_picture.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 16.12.2026.
//
//  Picture of a word from assets/images/words. It pops in when shown and
//  bounces when tapped.
//

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'motion.dart';

class WordPicture extends StatefulWidget {
  final String name;
  final double size;

  const WordPicture(this.name, {super.key, this.size = 48});

  @override
  State<WordPicture> createState() => _WordPictureState();
}

class _WordPictureState extends State<WordPicture> {
  var _taps = 0;

  @override
  Widget build(BuildContext context) => GestureDetector(
    // Only a bounce: a screen reader would find a button without a name.
    excludeFromSemantics: true,
    onTap: () => setState(() => _taps++),
    child: PopIn(
      // A new key on each tap plays the pop again.
      key: ValueKey(_taps),
      child: SvgPicture.asset(
        'assets/images/words/${widget.name}.svg',
        width: widget.size,
        height: widget.size,
        excludeFromSemantics: true,
      ),
    ),
  );
}
