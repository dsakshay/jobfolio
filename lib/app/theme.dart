import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Jobfolio app theme — clean, modern, mobile-first.
///
/// Uses Material 3 with a professional blue primary color and Inter typeface.
/// Only the light theme is used in v1; the dark [ColorScheme] is defined
/// here so it's ready when we add dark mode in v2.
class AppTheme {
  const AppTheme._();

  // -- Brand colors --
  static const _primaryBlue = Color(0xFF2563EB);

  // -- Light color scheme --
  static final ColorScheme _lightScheme = ColorScheme.fromSeed(
    seedColor: _primaryBlue,
  );

  // -- Dark color scheme (ready for v2) --
  static final ColorScheme _darkScheme = ColorScheme.fromSeed(
    seedColor: _primaryBlue,
    brightness: Brightness.dark,
  );

  /// The light theme used throughout the app.
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _lightScheme,

      // Typography — Inter is clean, highly legible, and great for mobile.
      textTheme: GoogleFonts.interTextTheme(),

      // AppBar — clean, no elevation, surface color background
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: _lightScheme.surface,
        foregroundColor: _lightScheme.onSurface,
      ),

      // Cards — subtle elevation, rounded corners
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: _lightScheme.outlineVariant),
        ),
      ),

      // Input fields — outlined style, rounded
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightScheme.surfaceContainerLowest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _lightScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _lightScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _primaryBlue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      // Elevated buttons — rounded, no excessive shadow
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),

      // Filled buttons — primary action style
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }

  /// The dark theme — ready for v2 dark mode feature.
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _darkScheme,
      textTheme: GoogleFonts.interTextTheme(
        ThemeData(brightness: Brightness.dark).textTheme,
      ),
    );
  }
}
