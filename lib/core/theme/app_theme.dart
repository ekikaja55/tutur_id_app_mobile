import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color _primary = Color(0xFF6366F1);
  static const Color _lightBg = Color(0xFFF8FAFC);
  static const Color _darkBg = Color(0xFF0F172A);

  // Text Theme
  static TextTheme get _textTheme => GoogleFonts.plusJakartaSansTextTheme(
    const TextTheme(
      headlineMedium: TextStyle(fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 16),
    ),
  );

  // CardTheme
  static CardThemeData get _cardTheme => CardThemeData(
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    elevation: 2,
  );

  // Light Mode
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primary,
        primary: _primary,
        surface: _lightBg,
        brightness: Brightness.light,
      ),
      textTheme: _textTheme,
      cardTheme: _cardTheme,
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    );
  }

  // Dark Mode
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primary,
        surface: _darkBg,
        brightness: Brightness.dark,
      ),
      textTheme: _textTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      cardTheme: _cardTheme.copyWith(color: const Color(0xFF1E293B)),
    );
  }
}
