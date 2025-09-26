import 'package:flutter/material.dart';

/// Centralized color palette for the app.
class AppColors {
  AppColors._();

  static const Color primary = Color.fromARGB(255, 0, 205, 189);
  static const Color primaryVariant = Color.fromRGBO(0, 55, 255, 0.18);
  static const Color accent = Color(0xFF9E95FF);

  static const Color glassBackground = Colors.white;
  static const Color glassBorder = Colors.white;
  static const Color textDark = Color(0xFF2C2C2C);
}

/// Centralized theme configuration using OOP for reuse.
class AppTheme {
  const AppTheme._();

  static ThemeData light() {
    final ColorScheme colorScheme = ColorScheme.fromSeed(seedColor: AppColors.primary);
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: colorScheme,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.glassBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }

  static const LinearGradient appGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[
      AppColors.primary,
      AppColors.primaryVariant,
      AppColors.accent,
    ],
  );
}


