import 'package:flutter/material.dart';

class AppThem {
  static ThemeData ligth = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6B5CCA),
      brightness: Brightness.light,
      primary: const Color(0xFF6B5CCA),
      secondary: const Color(0xFF69B69E),
      surface: const Color(0xFFFDFCFC),
    ),
    scaffoldBackgroundColor: const Color(0xFFFDFCFC),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF6B5CCA),
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF69B69E),
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFE4AC03),
      brightness: Brightness.dark,
      primary: const Color(0xFFE4AC03),
      secondary: const Color(0xFF69B69E),
      surface: const Color(0xFF121212),
    ),
    scaffoldBackgroundColor: const Color(0xFF0A0909),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(255, 9, 9, 9),
      foregroundColor: Color(0xFFE4AC03),
      centerTitle: true,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF69B69E),
        foregroundColor: Colors.black87,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
  );
}
