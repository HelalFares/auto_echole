import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _seedColor = Color(0xFF1E40AF); // Bleu Auto-École Pro

  static TextTheme _textTheme(String langCode, TextTheme base) {
    return langCode == 'ar'
        ? GoogleFonts.cairoTextTheme(base)
        : GoogleFonts.interTextTheme(base);
  }

  static ThemeData light(String langCode) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        brightness: Brightness.light,
      ),
    );
    return base.copyWith(textTheme: _textTheme(langCode, base.textTheme));
  }

  static ThemeData dark(String langCode) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        brightness: Brightness.dark,
      ),
    );
    return base.copyWith(textTheme: _textTheme(langCode, base.textTheme));
  }
}