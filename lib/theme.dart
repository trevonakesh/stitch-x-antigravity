import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primary = Color(0xFF001E40);
  static const Color primaryContainer = Color(0xFF003366);
  static const Color onPrimaryContainer = Color(0xFF799DD6);
  static const Color secondary = Color(0xFFA04100);
  static const Color secondaryContainer = Color(0xFFFE6B00);
  static const Color onSecondaryContainer = Color(0xFF572000);
  static const Color tertiary = Color(0xFF171F24);
  static const Color tertiaryContainer = Color(0xFF2C3439);
  static const Color surface = Color(0xFFF9F9FC);
  static const Color surfaceContainer = Color(0xFFEEEEF0);
  static const Color onSurface = Color(0xFF1A1C1E);
  static const Color onSurfaceVariant = Color(0xFF43474F);
  static const Color outline = Color(0xFF737780);
  static const Color error = Color(0xFFBA1A1A);
  static const Color background = Color(0xFFF9F9FC);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        tertiary: tertiary,
        tertiaryContainer: tertiaryContainer,
        surface: surface,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        error: error,
        background: background,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(
        const TextTheme(
          displayLarge: TextStyle(fontSize: 40, fontWeight: FontWeight.w700, letterSpacing: -0.02, color: onSurface),
          displayMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.02, color: onSurface),
          displaySmall: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: onSurface),
          headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: onSurface),
          bodyLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: onSurface),
          bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: onSurfaceVariant),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.05, color: onSurfaceVariant),
          labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: outline),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryContainer,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
    );
  }
}
