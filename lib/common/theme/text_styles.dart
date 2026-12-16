import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/schemas.dart';

class AppTextStyles {
  final AppColorSchema _c;

  const AppTextStyles(this._c);

  TextStyle get pageTitle {
    return TextStyle(fontSize: 20, fontWeight: .w600, color: _c.textPrimary);
  }

  TextStyle get body =>
      TextStyle(fontSize: 16, height: 1.5, color: _c.textPrimary);

  TextStyle get secondary => TextStyle(fontSize: 14, color: _c.textSecondary);

  /// iOS headline: 17 semibold.
  TextStyle get headline =>
      TextStyle(fontSize: 17, fontWeight: .w600, color: _c.textPrimary);

  /// Arabic with full harakat needs a Naskh font and extra line height,
  /// otherwise the marks above and below the letters get clipped.
  TextStyle arabic({double size = 22}) => GoogleFonts.notoNaskhArabic(
    fontSize: size,
    height: 1.9,
    color: _c.textPrimary,
  );
}
