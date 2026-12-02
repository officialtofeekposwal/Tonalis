import 'package:flutter/material.dart';

/// Raw color constants for Tonalis light and dark themes.
abstract final class TonalisPalette {
  // Brand
  static const Color signalCoral = Color(0xFFFF3B5C);
  static const Color deepCoral = Color(0xFFD91E43);
  static const Color electricViolet = Color(0xFF7C4DFF);
  static const Color royalViolet = Color(0xFF5B2CE0);
  static const Color warmAmber = Color(0xFFFFB020);
  static const Color deepAmber = Color(0xFFB26A00);

  // Dark Neutrals
  static const Color obsidian = Color(0xFF0B0B10);
  static const Color charcoal = Color(0xFF14141C);
  static const Color graphite = Color(0xFF1C1C28);
  static const Color slateHairline = Color(0xFF2A2A38);
  static const Color pureWhite = Color(0xFFF7F7FA);
  static const Color mutedMist = Color(0xFF9A9AA8);

  // Light Neutrals
  static const Color alabaster = Color(0xFFF7F7FA);
  static const Color purePaper = Color(0xFFFFFFFF);
  static const Color softFog = Color(0xFFECECF2);
  static const Color mistHairline = Color(0xFFDCDCE6);
  static const Color obsidianInk = Color(0xFF0B0B10);
  static const Color slateGray = Color(0xFF525260);

  // Semantic
  static const Color successDark = Color(0xFF1ED760);
  static const Color successLight = Color(0xFF0E8A3D);
  static const Color warningDark = Color(0xFFFFB020);
  static const Color warningLight = Color(0xFFB26A00);
  static const Color errorDark = Color(0xFFFF4D4F);
  static const Color errorLight = Color(0xFFC9242B);
}
