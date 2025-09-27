// ignore_for_file: unreachable_switch_default

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/types/reader_enums.dart';

class AppTheme {
  static ThemeData themeFor(ReaderThemeMode mode) {
    switch (mode) {
      case ReaderThemeMode.dark:
        return _dark;
      case ReaderThemeMode.sepia:
        return _sepia;
      case ReaderThemeMode.light:
      default:
        return _light;
    }
  }

  static final _baseTextTheme = GoogleFonts.loraTextTheme();

  static final _light = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0066CC)),
    textTheme: _baseTextTheme.copyWith(
      bodyLarge: _baseTextTheme.bodyLarge?.copyWith(height: 1.4),
      bodyMedium: _baseTextTheme.bodyMedium?.copyWith(height: 1.4),
    ),
    scaffoldBackgroundColor: const Color(0xFFF8F9FB),
    useMaterial3: true,
  );

  static final _dark = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF66AAFF), brightness: Brightness.dark),
    textTheme: _baseTextTheme.apply(bodyColor: const Color(0xFFEAEAEA), displayColor: const Color(0xFFEAEAEA)),
    scaffoldBackgroundColor: const Color(0xFF111214),
    useMaterial3: true,
  );

  static final _sepia = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B6B3E)),
    scaffoldBackgroundColor: const Color(0xFFF3E7D3),
    textTheme: GoogleFonts.merriweatherTextTheme().apply(
      bodyColor: const Color(0xFF3A2E22),
      displayColor: const Color(0xFF3A2E22),
    ),
    useMaterial3: true,
  );
}
