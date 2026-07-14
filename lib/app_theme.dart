import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFFAF7F2);
  static const Color surface = Colors.white;
  static const Color ink = Color(0xFF2B2420);
  static const Color inkSoft = Color(0xFF7A716A);

  static const Color primary = Color(0xFFE0794A); // terracotta
  static const Color success = Color(0xFF4A8C7C); // teal green
  static const Color error = Color(0xFFC7566F); // berry rose
}

class AppTheme {
  static ThemeData get light {
    final headingFont = GoogleFonts.fraunces();
    final bodyFont = GoogleFonts.inter();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        foregroundColor: AppColors.ink,
        titleTextStyle: headingFont.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
      textTheme: TextTheme(
        headlineMedium: headingFont.copyWith(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleMedium: bodyFont.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        bodyMedium: bodyFont.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.inkSoft,
        ),
        labelLarge: bodyFont.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}