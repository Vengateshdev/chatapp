import 'package:flutter/material.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  colorScheme: const ColorScheme.dark(
      primary: Color(0xFF3B82F6),
      secondary: Color(0xFF22C55E),
      surface: Color(0xFF0F172A),
      onPrimary: Colors.white,
      onSurface: Color(0xFFE5E7EB),
      secondaryContainer: Color(0xFF020617)),
  scaffoldBackgroundColor: const Color(0xFF020617),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF020617),
    elevation: 0,
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: Color(0xFF3B82F6),
    unselectedItemColor: Color(0xFF94A3B8),
    backgroundColor: Color(0xFF020617),
  ),
  cardTheme: CardTheme(
    color: const Color(0xFF0F172A),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
);
