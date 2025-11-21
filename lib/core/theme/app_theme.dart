import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const _primaryColor = Color(0xFF4A6FA5);
  static const _scaffoldBackground = Color(0xFFF7F9FC);

  static ThemeData get light {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor),
      primaryColor: _primaryColor,
      scaffoldBackgroundColor: _scaffoldBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
    );
  }
}
