import 'package:flutter/material.dart';

/// Semantic color tokens for Tonalis light and dark themes.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.warning,
    required this.error,
  });

  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color success;
  final Color warning;
  final Color error;

  static const AppColors dark = AppColors(
    primary: Color(0xFFFF3B5C),
    secondary: Color(0xFF7C4DFF),
    accent: Color(0xFFFFB020),
    background: Color(0xFF0B0B10),
    surface: Color(0xFF14141C),
    surfaceElevated: Color(0xFF1C1C28),
    border: Color(0xFF2A2A38),
    textPrimary: Color(0xFFF7F7FA),
    textSecondary: Color(0xFF9A9AA8),
    success: Color(0xFF1ED760),
    warning: Color(0xFFFFB020),
    error: Color(0xFFFF4D4F),
  );

  static const AppColors light = AppColors(
    primary: Color(0xFFD91E43),
    secondary: Color(0xFF5B2CE0),
    accent: Color(0xFFB26A00),
    background: Color(0xFFF7F7FA),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFECECF2),
    border: Color(0xFFDCDCE6),
    textPrimary: Color(0xFF0B0B10),
    textSecondary: Color(0xFF525260),
    success: Color(0xFF0E8A3D),
    warning: Color(0xFFB26A00),
    error: Color(0xFFC9242B),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? success,
    Color? warning,
    Color? error,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}
