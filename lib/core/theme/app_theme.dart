import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData dark() => _build(AppLabColors.dark, Brightness.dark);
  static ThemeData light() => _build(AppLabColors.light, Brightness.light);
  static ThemeData _build(AppLabColors c, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: c.accentPrimary,
      brightness: brightness,
      surface: c.bgSurface,
      error: c.semanticError,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: BorderSide(color: c.borderSubtle),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bgCanvas,
      extensions: [c],
      textTheme: appTextTheme(c.textPrimary, c.textSecondary),
      appBarTheme: AppBarTheme(
        backgroundColor: c.bgCanvas,
        foregroundColor: c.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: c.bgSurface,
        elevation: 0,
        shape: shape,
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.bgSurfaceElevated,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: c.borderFocus, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.bgSurface,
        indicatorColor: c.accentPrimary.withValues(alpha: 0.15),
        elevation: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.bgSurface,
        selectedColor: c.accentPrimary.withValues(alpha: 0.15),
        side: BorderSide(color: c.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        labelStyle: TextStyle(color: c.textSecondary, fontSize: 12),
      ),
      dividerTheme: DividerThemeData(color: c.borderSubtle, thickness: 1),
    );
  }
}
