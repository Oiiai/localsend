import 'package:flutter/material.dart';

enum ColorMode {
  system, // dynamic colors
  localsend,
  oled,
  yaru,
  custom, // user-defined seed color
}

/// Named seed colors aligned with Piliplus' preset color list.
///
/// Kept separate from [ColorMode] so the color mode enum does not grow with every preset.
/// Persisted by [name] under `ls_preset_color` (`null` = custom picker color / default).
enum PresetColor {
  rose(0xFFE91E63, 'Rose'),
  amethyst(0xFF9C27B0, 'Amethyst'),
  sapphire(0xFF2196F3, 'Sapphire'),
  amber(0xFFFF9800, 'Amber'),
  ruby(0xFFF44336, 'Ruby')
  ;

  final int seedValue;
  final String label;

  const PresetColor(this.seedValue, this.label);

  Color get seedColor => Color(seedValue);
}

/// Material 3 palette variants, mirroring Piliplus' `schemeVariant` setting.
///
/// Persisted by [name] under `ls_scheme_variant`.
enum SchemeVariant {
  tonalSpot(DynamicSchemeVariant.tonalSpot, 'Tonal Spot'),
  vibrant(DynamicSchemeVariant.vibrant, 'Vibrant'),
  expressive(DynamicSchemeVariant.expressive, 'Expressive'),
  content(DynamicSchemeVariant.content, 'Content'),
  neutral(DynamicSchemeVariant.neutral, 'Neutral')
  ;

  final DynamicSchemeVariant variant;
  final String label;

  const SchemeVariant(this.variant, this.label);
}
