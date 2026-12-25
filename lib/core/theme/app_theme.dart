import 'package:flutter/material.dart';

// Flutter 3.29.2 · Dart 3.7.2 · State Mode: REACTIVE
class AppTheme {
  static const Color seedColor = const Color(0xFF0284C7);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor, brightness: Brightness.light),
        cardTheme: CardThemeData(elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0B0F19),
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor, brightness: Brightness.dark),
        cardTheme: CardThemeData(elevation: 0, color: const Color(0xFF131926), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      );
}
