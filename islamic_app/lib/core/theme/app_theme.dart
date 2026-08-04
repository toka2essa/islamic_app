import 'package:flutter/material.dart';
import 'colors_theme.dart';
import 'font_theme.dart';

abstract class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppFonts.sans,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.card,
        onSurface: AppColors.text,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.card,
        elevation: 0,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.text, fontFamily: AppFonts.sans),
        bodyMedium: TextStyle(color: AppColors.text, fontFamily: AppFonts.sans),
        bodySmall: TextStyle(color: AppColors.secondaryText, fontFamily: AppFonts.sans),
      ),
    );
  }
}
