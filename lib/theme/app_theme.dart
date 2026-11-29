import 'package:flutter/material.dart';

/// Flutter News design tokens — "newsroom" identity.
///
/// Direction: paper surfaces, ink text, one editorial red as the only
/// accent. No gradients, no glows, no rainbow category art; the article
/// photography carries the color (unslop passes: color, type, details).
class AppColors {
  AppColors._();

  // Light — paper
  static const Color background = Color(0xFFFAF8F4);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color raised = Color(0xFFF1EDE6);
  static const Color textPrimary = Color(0xFF1C1814);
  static const Color textSecondary = Color(0xFF5C554C);
  static const Color textMuted = Color(0xFF857C70);

  // Dark — graphite
  static const Color darkBackground = Color(0xFF161513);
  static const Color darkSurface = Color(0xFF1D1B19);
  static const Color darkRaised = Color(0xFF262421);
  static const Color darkTextPrimary = Color(0xFFEFE9E0);
  static const Color darkTextSecondary = Color(0xFFAAA398);
  static const Color darkTextMuted = Color(0xFF8A847A);

  // One accent — editorial red (toned to sit in the palette)
  static const Color accent = Color(0xFFC4372C);
  static const Color accentDark = Color(0xFFE0655A);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    const scheme = ColorScheme.light(
      primary: AppColors.accent,
      onPrimary: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.textPrimary.withValues(alpha: 0.08),
        thickness: 1,
        space: 32,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.accentDark,
      onPrimary: Color(0xFF1C1814),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.darkTextPrimary,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.darkTextPrimary.withValues(alpha: 0.08),
        thickness: 1,
        space: 32,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
