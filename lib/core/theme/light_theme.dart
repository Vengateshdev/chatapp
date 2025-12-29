import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  colorScheme: const ColorScheme.light(
      primary: Color(0xFF2563EB), // Blue
      secondary: Color(0xFF22C55E),
      surface: Colors.white,
      onPrimary: Colors.white,
      onSurface: Color(0xFF0F172A),
      secondaryContainer: Color(0xFFF8FAFC),
      tertiary: Color.fromARGB(255, 231, 229, 223)),
  scaffoldBackgroundColor: const Color(0xFFF8FAFC),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    elevation: 0,
    foregroundColor: Color(0xFF0F172A),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: Color(0xFF2563EB),
    unselectedItemColor: Color(0xFF94A3B8),
    backgroundColor: Colors.white,
  ),
  cardTheme: CardTheme(
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(fontSize: 14),
    titleMedium: TextStyle(fontWeight: FontWeight.w600),
  ),
);
