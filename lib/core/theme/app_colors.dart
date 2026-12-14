import 'package:flutter/material.dart';

@immutable
class AppLabColors extends ThemeExtension<AppLabColors> {
  const AppLabColors({
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSurfaceElevated,
    required this.bgStage,
    required this.borderSubtle,
    required this.borderFocus,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accentPrimary,
    required this.semanticSuccess,
    required this.semanticWarning,
    required this.semanticError,
  });
  final Color bgCanvas,
      bgSurface,
      bgSurfaceElevated,
      bgStage,
      borderSubtle,
      borderFocus,
      textPrimary,
      textSecondary,
      textMuted,
      accentPrimary,
      semanticSuccess,
      semanticWarning,
      semanticError;
  static const dark = AppLabColors(
    bgCanvas: Color(0xFF0D1117),
    bgSurface: Color(0xFF161B22),
    bgSurfaceElevated: Color(0xFF21262D),
    bgStage: Color(0xFF090C10),
    borderSubtle: Color(0xFF30363D),
    borderFocus: Color(0xFF38BDF8),
    textPrimary: Color(0xFFF0F6FC),
    textSecondary: Color(0xFF8B949E),
    textMuted: Color(0xFF6E7681),
    accentPrimary: Color(0xFF38BDF8),
    semanticSuccess: Color(0xFF3FB950),
    semanticWarning: Color(0xFFD29922),
    semanticError: Color(0xFFF85149),
  );
  static const light = AppLabColors(
    bgCanvas: Color(0xFFF4F5F7),
    bgSurface: Color(0xFFFFFFFF),
    bgSurfaceElevated: Color(0xFFF8FAFC),
    bgStage: Color(0xFFE8ECF0),
    borderSubtle: Color(0xFFD0D7DE),
    borderFocus: Color(0xFF02569B),
    textPrimary: Color(0xFF1F2328),
    textSecondary: Color(0xFF656D76),
    textMuted: Color(0xFF8C959F),
    accentPrimary: Color(0xFF02569B),
    semanticSuccess: Color(0xFF1A7F37),
    semanticWarning: Color(0xFF9A6700),
    semanticError: Color(0xFFCF222E),
  );
  @override
  AppLabColors copyWith({
    Color? bgCanvas,
    Color? bgSurface,
    Color? bgSurfaceElevated,
    Color? bgStage,
    Color? borderSubtle,
    Color? borderFocus,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accentPrimary,
    Color? semanticSuccess,
    Color? semanticWarning,
    Color? semanticError,
  }) => AppLabColors(
    bgCanvas: bgCanvas ?? this.bgCanvas,
    bgSurface: bgSurface ?? this.bgSurface,
    bgSurfaceElevated: bgSurfaceElevated ?? this.bgSurfaceElevated,
    bgStage: bgStage ?? this.bgStage,
    borderSubtle: borderSubtle ?? this.borderSubtle,
    borderFocus: borderFocus ?? this.borderFocus,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    textMuted: textMuted ?? this.textMuted,
    accentPrimary: accentPrimary ?? this.accentPrimary,
    semanticSuccess: semanticSuccess ?? this.semanticSuccess,
    semanticWarning: semanticWarning ?? this.semanticWarning,
    semanticError: semanticError ?? this.semanticError,
  );
  @override
  AppLabColors lerp(ThemeExtension<AppLabColors>? other, double t) {
    if (other is! AppLabColors) return this;
    return AppLabColors(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgSurfaceElevated: Color.lerp(
        bgSurfaceElevated,
        other.bgSurfaceElevated,
        t,
      )!,
      bgStage: Color.lerp(bgStage, other.bgStage, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderFocus: Color.lerp(borderFocus, other.borderFocus, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      semanticSuccess: Color.lerp(semanticSuccess, other.semanticSuccess, t)!,
      semanticWarning: Color.lerp(semanticWarning, other.semanticWarning, t)!,
      semanticError: Color.lerp(semanticError, other.semanticError, t)!,
    );
  }
}
