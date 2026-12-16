import 'package:flutter/material.dart';

import 'core/schemas.dart';

class LightColorScheme implements AppColorSchema {
  @override
  Color get primary => const Color(0xFF007AFF);

  @override
  Color get secondary => const Color(0xFF20293A);

  @override
  Color get error => const Color(0xFFFF3B30);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get surfaceSelected => const Color(0xFFE5E5EA);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get onSecondary => const Color(0xFFFFFFFF);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get onSurface => const Color(0xFF000000);

  @override
  Color get success => const Color(0xFF34C759);

  @override
  Color get scaffoldBackground => const Color(0xFFF2F2F7);

  @override
  Color get border => const Color(0xFFC6C6C8);

  @override
  Color get divider => const Color(0xFFC6C6C8);

  @override
  Color get shadow => const Color(0x1A000000);

  @override
  Color get hint => const Color(0x993C3C43);

  @override
  Color get disabled => const Color(0xFFC7C7CC);

  @override
  Color get onSuccess => const Color(0xFFFFFFFF);

  @override
  Color get textPrimary => const Color(0xFF000000);

  @override
  Color get textSecondary => const Color(0x993C3C43);
}
