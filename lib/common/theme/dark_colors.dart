import 'package:flutter/material.dart';

import 'core/schemas.dart';

class DarkColorScheme implements AppColorSchema {
  @override
  Color get primary => const Color(0xFF5AB0F7);

  @override
  Color get secondary => const Color(0xFFD5DBE5);

  @override
  Color get error => const Color(0xFFFF6B60);

  @override
  Color get surface => const Color(0xFF1C1F26);

  @override
  Color get surfaceSelected => const Color(0xFF2A2F38);

  @override
  Color get onPrimary => const Color(0xFF0B1A29);

  @override
  Color get onSecondary => const Color(0xFF14151A);

  @override
  Color get onError => const Color(0xFF14151A);

  @override
  Color get onSurface => const Color(0xFFECEFF3);

  @override
  Color get success => const Color(0xFF3DD68C);

  @override
  Color get scaffoldBackground => const Color(0xFF121418);

  @override
  Color get border => const Color(0xFF454B55);

  @override
  Color get divider => const Color(0xFF353A43);

  @override
  Color get shadow => const Color(0x40000000);

  @override
  Color get hint => const Color(0x99ECEFF3);

  @override
  Color get disabled => const Color(0xFF5A606A);

  @override
  Color get onSuccess => const Color(0xFF0B1A12);

  @override
  Color get textPrimary => const Color(0xFFECEFF3);

  @override
  Color get textSecondary => const Color(0x99ECEFF3);
}
