import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ─────────────────────────────────────────
  // BRAND COLORS
  // ─────────────────────────────────────────

  // Primary — digeser lebih gelap agar kontras WCAG AA terpenuhi (#5155E8 ~4.6:1)
  static const Color _colorPrimary = Color(0xFF5155E8);

  // Secondary — tetap, dipakai untuk tombol di dark mode
  static const Color _colorSecondary = Color(0xFF8494FF);

  // Accent / Lavender — chip, badge, highlight ringan
  static const Color _colorAccent = Color(0xFFC9BEFF);

  // Soft Pink — surface light, onboarding, pencapaian
  static const Color _colorLightSurface = Color(0xFFFFDBFD);

  // ─────────────────────────────────────────
  // DARK MODE BACKGROUNDS
  // Diganti dari cokelat-merah ke abu-biru gelap agar kohesif
  // ─────────────────────────────────────────
  static const Color _darkBg = Color(0xFF37353E); // sesuai palet aslimu
  static const Color _darkSurface = Color(0xFF44444E); // surface card
  static const Color _darkMid = Color(
    0xFF7A7A8A,
  ); // subtitle / hint (ganti dari #715A5A)
  static const Color _darkText = Color(0xFFD3DAD9); // teks utama dark

  // ─────────────────────────────────────────
  // SEMANTIC COLORS
  // ─────────────────────────────────────────
  static const Color colorSuccess = Color(0xFF2DB87A); // ✓ benar / selesai
  static const Color colorError = Color(0xFFE05555); // ✗ salah / error
  static const Color colorWarning = Color(0xFFF0A030); // ⚠ perhatian

  // ─────────────────────────────────────────
  // TEXT THEME — Plus Jakarta Sans
  // ─────────────────────────────────────────
  static TextTheme get _textTheme => GoogleFonts.plusJakartaSansTextTheme(
    const TextTheme(
      displayLarge: TextStyle(fontWeight: FontWeight.bold, letterSpacing: -1.0),
      displayMedium: TextStyle(
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),
      headlineLarge: TextStyle(
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.bold,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(fontSize: 16, height: 1.6),
      bodyMedium: TextStyle(fontSize: 14, height: 1.6),
      bodySmall: TextStyle(fontSize: 12),
      labelLarge: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.2),
    ),
  );

  // ─────────────────────────────────────────
  // SHARED COMPONENT THEMES
  // ─────────────────────────────────────────
  static CardThemeData get _cardTheme => CardThemeData(
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 0,
  );

  static AppBarTheme get _appBarTheme => const AppBarTheme(
    centerTitle: false,
    elevation: 0,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
  );

  static InputDecorationTheme get _inputTheme => InputDecorationTheme(
    filled: true,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );

  static ElevatedButtonThemeData get _elevatedBtnTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      );

  static FilledButtonThemeData get _filledBtnTheme => FilledButtonThemeData(
    style: FilledButton.styleFrom(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      textStyle: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
    ),
  );

  // ─────────────────────────────────────────
  // LIGHT MODE
  // ─────────────────────────────────────────
  static ThemeData get light {
    const Color onPrimaryContainer = Color(
      0xFF1E1B4B,
    ); // teks gelap di atas lavender

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme(
        brightness: Brightness.light,

        // Primary
        primary: _colorPrimary,
        onPrimary: Colors.white,
        primaryContainer: _colorAccent, // lavender — badge, chip
        onPrimaryContainer: onPrimaryContainer,

        // Secondary
        secondary: _colorSecondary,
        onSecondary: Colors.white,
        secondaryContainer: Color(0xFFDDE3FF),
        onSecondaryContainer: Color(0xFF1A1F5C),

        // Tertiary — pink soft untuk pencapaian / komunitas
        tertiary: Color(0xFFD966D6),
        onTertiary: Colors.white,
        tertiaryContainer: _colorLightSurface,
        onTertiaryContainer: Color(0xFF5C1A5A),

        // Error / Semantic
        error: colorError,
        onError: Colors.white,

        // Surfaces
        surface: Color(0xFFFDFCFF), // putih bersih
        onSurface: Color(0xFF1C1B2E), // hampir hitam, bukan hitam murni
        surfaceContainerHighest: _colorLightSurface, // pink untuk card khusus
        onSurfaceVariant: Color(0xFF5A5870), // teks sekunder
        // Outline
        outline: Color(0xFFBDB9D0),
        outlineVariant: Color(0xFFE4E0F0),
      ),

      textTheme: _textTheme,
      cardTheme: _cardTheme.copyWith(color: Colors.white),
      appBarTheme: _appBarTheme,
      inputDecorationTheme: _inputTheme.copyWith(
        fillColor: const Color(0xFFF4F3FF),
      ),
      elevatedButtonTheme: _elevatedBtnTheme,
      filledButtonTheme: _filledBtnTheme,

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor: _colorAccent,
        labelStyle: GoogleFonts.plusJakartaSans(
          color: onPrimaryContainer,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide.none,
      ),

      // SnackBar
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ─────────────────────────────────────────
  // DARK MODE
  // ─────────────────────────────────────────
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme(
        brightness: Brightness.dark,

        // Primary — pakai secondary yang lebih terang agar kontras di bg gelap
        primary: _colorSecondary, // #8494FF — lebih mudah dibaca di dark
        onPrimary: Color(0xFF1A1D4A),
        primaryContainer: Color(0xFF3A3D6E), // container tombol/chip di dark
        onPrimaryContainer: Color(0xFFCDD5FF),

        // Secondary
        secondary: _colorAccent, // lavender sebagai secondary di dark
        onSecondary: Color(0xFF2E2A50),
        secondaryContainer: Color(0xFF44444E),
        onSecondaryContainer: _darkText,

        // Tertiary
        tertiary: Color(0xFFD48FD2),
        onTertiary: Color(0xFF3A1A38),
        tertiaryContainer: Color(0xFF52345A),
        onTertiaryContainer: Color(0xFFF2CDEF),

        // Error
        error: Color(0xFFFF8A8A),
        onError: Color(0xFF5C1A1A),

        // Surfaces — abu-biru gelap kohesif
        surface: _darkBg, // #37353E
        onSurface: _darkText, // #D3DAD9
        surfaceContainerHighest: _darkSurface, // #44444E (card)
        onSurfaceVariant: _darkMid, // #7A7A8A (teks sekunder)
        // Outline
        outline: Color(0xFF6A6878),
        outlineVariant: Color(0xFF4E4C5A),
      ),

      textTheme: _textTheme.apply(
        bodyColor: _darkText,
        displayColor: _darkText,
      ),

      cardTheme: _cardTheme.copyWith(color: _darkSurface),
      appBarTheme: _appBarTheme,

      inputDecorationTheme: _inputTheme.copyWith(fillColor: _darkSurface),
      elevatedButtonTheme: _elevatedBtnTheme,
      filledButtonTheme: _filledBtnTheme,

      chipTheme: ChipThemeData(
        backgroundColor: Color(0xFF3A3D6E),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: Color(0xFFCDD5FF),
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide.none,
      ),

      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ─────────────────────────────────────────
  // SEMANTIC COLOR HELPERS
  // Gunakan ini untuk status: jawaban benar/salah, progress, dll.
  // ─────────────────────────────────────────

  /// Warna teks/icon untuk status sukses
  static Color successColor(BuildContext context) => colorSuccess;

  /// Warna teks/icon untuk status error
  static Color errorColor(BuildContext context) => colorError;

  /// Warna teks/icon untuk peringatan
  static Color warningColor(BuildContext context) => colorWarning;

  /// Surface lembut untuk card sukses (benar/selesai)
  static Color successSurface(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? const Color(0xFF1A3D2E) : const Color(0xFFE6F9F0);
  }

  /// Surface lembut untuk card error (salah)
  static Color errorSurface(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? const Color(0xFF3D1A1A) : const Color(0xFFFDEAEA);
  }

  /// Surface lembut untuk warning
  static Color warningSurface(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? const Color(0xFF3D2A0A) : const Color(0xFFFFF4E0);
  }
}
