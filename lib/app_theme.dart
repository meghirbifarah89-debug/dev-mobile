import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF0B3C5D);
  static const Color accent = Color(0xFFD9822B);
  static const Color background = Color(0xFFF4F8FB);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: accent,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(220, 48),
        shape: const StadiumBorder(),
      ),
    ),
  );
}