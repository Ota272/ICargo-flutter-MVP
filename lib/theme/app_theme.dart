import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color brandBlue = Color(0xFF1FA0FF);
  static const Color brandBlueDark = Color(0xFF0F7ACC);
  static const Color brandBlueGlow = Color(0xFF55C2FF);

  static const Color black = Color(0xFF0A0A0A);
  static const Color nearBlack = Color(0xFF15171B);
  static const Color graphite = Color(0xFF272A30);

  static const Color surface = Color(0xFFF3F5F8);
  static const Color surfaceAlt = Color(0xFFE9ECF1);
  static const Color cardBorder = Color(0xFFE1E4EA);

  static const Color textPrimary = Color(0xFF101216);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF9AA1AC);

  static const LinearGradient promoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0B1220), Color(0xFF0F4F8C), Color(0xFF1FA0FF)],
    stops: [0.0, 0.55, 1.0],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final base = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brandBlue,
        brightness: Brightness.light,
        primary: AppColors.brandBlue,
        onPrimary: Colors.white,
        surface: Colors.white,
        onSurface: AppColors.textPrimary,
      ),
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.brandBlue,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        elevation: 8,
      ),
      dividerColor: AppColors.cardBorder,
    );
  }
}
