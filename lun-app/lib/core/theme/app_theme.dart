import 'package:flutter/material.dart';

class AppTheme {
  static const Color _deepNavy = Color(0xFF0D1B2A);
  static const Color _softSilver = Color(0xFFCED4DA);
  static const Color _warmAccent = Color(0xFFF4A261);

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _warmAccent,
      brightness: Brightness.dark,
      background: _deepNavy,
      surface: const Color(0xFF1B263B),
      primary: _warmAccent,
      secondary: const Color(0xFF6C757D),
      onPrimary: Colors.black,
      onSecondary: _softSilver,
    );

    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.background,
      useMaterial3: true,
      textTheme: Typography.whiteMountainView.apply(
        bodyColor: _softSilver,
        displayColor: _softSilver,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: _softSilver,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: _warmAccent,
        unselectedItemColor: _softSilver.withOpacity(0.7),
      ),
    );
  }
}
