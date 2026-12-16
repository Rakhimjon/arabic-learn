import 'package:flutter/material.dart';

import 'core/schemas.dart';

class DarkColorScheme implements AppColorSchema {
  @override
  Color get primary => const Color(0xFF0A84FF);

  @override
  Color get secondary => const Color(0xFFD5DBE5);

  @override
  Color get error => const Color(0xFFFF453A);

  @override
  Color get surface => const Color(0xFF1C1C1E);

  @override
  Color get surfaceSelected => const Color(0xFF2C2C2E);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get onSecondary => const Color(0xFF14151A);

  @override
  Color get onError => const Color(0xFF14151A);

  @override
  Color get onSurface => const Color(0xFFFFFFFF);

  @override
  Color get success => const Color(0xFF30D158);

  @override
  Color get scaffoldBackground => const Color(0xFF000000);

  @override
  Color get border => const Color(0xFF38383A);

  @override
  Color get divider => const Color(0xFF38383A);

  @override
  Color get shadow => const Color(0x40000000);

  @override
  Color get hint => const Color(0x99EBEBF5);

  @override
  Color get disabled => const Color(0xFF48484A);

  @override
  Color get onSuccess => const Color(0xFFFFFFFF);

  @override
  Color get textPrimary => const Color(0xFFFFFFFF);

  @override
  Color get textSecondary => const Color(0x99EBEBF5);
}
