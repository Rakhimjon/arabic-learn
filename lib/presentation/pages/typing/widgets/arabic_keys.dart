//
//  arabic_keys.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 29.12.2026.
//
//  Arabic keyboard on the page, in the usual Arabic layout, so nobody has to
//  install one. A computer's keyboard types the same letters by position.
//

import 'package:arabic_learn/common/extensions/mediaquery_extensions.dart';
import 'package:arabic_learn/common/theme/core/functions.dart';
import 'package:arabic_learn/common/words/words.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

/// Rows as on a keyboard, left to right: Latin key cap and Arabic letters.
/// The first row is typed with Shift, except ذ.
const arabicKeyRows = [
  [('`', 'ذ'), ('⇧H', 'أ'), ('⇧Y', 'إ'), ('⇧N', 'آ')],
  [
    ('Q', 'ض'),
    ('W', 'ص'),
    ('E', 'ث'),
    ('R', 'ق'),
    ('T', 'ف'),
    ('Y', 'غ'),
    ('U', 'ع'),
    ('I', 'ه'),
    ('O', 'خ'),
    ('P', 'ح'),
    ('[', 'ج'),
    (']', 'د'),
  ],
  [
    ('A', 'ش'),
    ('S', 'س'),
    ('D', 'ي'),
    ('F', 'ب'),
    ('G', 'ل'),
    ('H', 'ا'),
    ('J', 'ت'),
    ('K', 'ن'),
    ('L', 'م'),
    (';', 'ك'),
    ("'", 'ط'),
  ],
  [
    ('Z', 'ئ'),
    ('X', 'ء'),
    ('C', 'ؤ'),
    ('V', 'ر'),
    ('B', 'لا'),
    ('N', 'ى'),
    ('M', 'ة'),
    (',', 'و'),
    ('.', 'ز'),
    ('/', 'ظ'),
  ],
];

final _byCap = {
  for (final row in arabicKeyRows)
    for (final (cap, letters) in row) cap: letters,
};

final _capOf = {
  PhysicalKeyboardKey.backquote: '`',
  PhysicalKeyboardKey.bracketLeft: '[',
  PhysicalKeyboardKey.bracketRight: ']',
  PhysicalKeyboardKey.semicolon: ';',
  PhysicalKeyboardKey.quote: "'",
  PhysicalKeyboardKey.comma: ',',
  PhysicalKeyboardKey.period: '.',
  PhysicalKeyboardKey.slash: '/',
  // USB codes of A to Z follow each other.
  for (var i = 0; i < 26; i++)
    PhysicalKeyboardKey(PhysicalKeyboardKey.keyA.usbHidUsage + i):
        String.fromCharCode(65 + i),
};

/// Letters for a key of a computer's keyboard, whatever its language is;
/// null when it types none.
String? arabicLettersOf(KeyEvent event, {required bool shift}) {
  final character = event.character ?? '';
  // An Arabic layout is already on.
  if (RegExp('^[\u0621-\u063A\u0641-\u064A]+\$').hasMatch(character)) {
    return character;
  }
  final cap = _capOf[event.physicalKey];
  return cap == null ? null : (shift ? _byCap['⇧$cap'] : null) ?? _byCap[cap];
}

class ArabicKeys extends StatelessWidget {
  final void Function(String letters) onType;
  final VoidCallback onErase;

  const ArabicKeys({super.key, required this.onType, required this.onErase});

  @override
  Widget build(BuildContext context) => Column(
    spacing: 6,
    children: [
      for (final (i, row) in arabicKeyRows.indexed)
        Row(
          // The place on the keyboard, not the reading order.
          textDirection: .ltr,
          spacing: 4,
          children: [
            for (final (cap, letters) in row)
              Expanded(
                child: _Key(
                  label: letters,
                  cap: cap,
                  onTap: () => onType(letters),
                ),
              ),
            if (i == 0)
              Expanded(
                child: _Key(
                  label: Words.erase.str,
                  icon: CupertinoIcons.delete_left,
                  onTap: onErase,
                ),
              ),
          ],
        ),
      _Key(label: Words.space.str, small: true, onTap: () => onType(' ')),
    ],
  );
}

class _Key extends StatelessWidget {
  final String label;

  /// Latin letter on a computer's keyboard, shown on wide screens.
  final String? cap;

  /// Shown instead of [label], which is then only read aloud.
  final IconData? icon;
  final bool small;
  final VoidCallback onTap;

  const _Key({
    required this.label,
    this.cap,
    this.icon,
    this.small = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Semantics(
      label: label,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: CupertinoButton(
        padding: .zero,
        minimumSize: const Size(0, 44),
        borderRadius: .circular(8),
        color: c.textSecondary.withValues(alpha: 0.18),
        onPressed: onTap,
        child: SizedBox(
          height: 44,
          width: double.infinity,
          child: Stack(
            alignment: .center,
            children: [
              if (icon != null)
                Icon(icon, size: 20, color: c.textPrimary)
              else
                Text(
                  label,
                  style: small
                      ? context.textStyles.secondary
                      : context.textStyles.arabic(size: 20).copyWith(height: 1),
                ),
              if (cap != null && context.isDesktop)
                Positioned(
                  top: 2,
                  left: 5,
                  child: Text(
                    cap!,
                    style: context.textStyles.secondary.copyWith(fontSize: 10),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
