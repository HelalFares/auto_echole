import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const royalBlue = Color(0xFF1E3A8A);
  static const amberGold = Color(0xFFF59E0B);
  static const deepNavy = Color(0xFF0F172A);
  static const crispLight = Color(0xFFF8FAFC);

  static TextTheme _textTheme(String langCode, TextTheme base) {
    final bodyTheme = langCode == 'ar'
        ? GoogleFonts.cairoTextTheme(base)
        : GoogleFonts.plusJakartaSansTextTheme(base);

    if (langCode == 'ar') return bodyTheme;

    return bodyTheme.copyWith(
      headlineLarge: GoogleFonts.montserrat(textStyle: base.headlineLarge, fontWeight: FontWeight.w700),
      headlineMedium: GoogleFonts.montserrat(textStyle: base.headlineMedium, fontWeight: FontWeight.w700),
      headlineSmall: GoogleFonts.montserrat(textStyle: base.headlineSmall, fontWeight: FontWeight.w700),
      titleLarge: GoogleFonts.montserrat(textStyle: base.titleLarge, fontWeight: FontWeight.w700),
    );
  }

  static ThemeData light(String langCode) {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: crispLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: royalBlue,
        primary: royalBlue,
        secondary: amberGold,
        surface: Colors.white,
        brightness: Brightness.light,
      ),
    );
    return base.copyWith(
      textTheme: _textTheme(langCode, base.textTheme),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: royalBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  static ThemeData dark(String langCode) {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: deepNavy,
      colorScheme: ColorScheme.fromSeed(
        seedColor: royalBlue,
        primary: amberGold,
        secondary: royalBlue,
        surface: const Color(0xFF1E293B),
        brightness: Brightness.dark,
      ),
    );
    return base.copyWith(
      textTheme: _textTheme(langCode, base.textTheme),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: amberGold,
          foregroundColor: deepNavy,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}