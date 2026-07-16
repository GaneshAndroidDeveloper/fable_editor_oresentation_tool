// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryDark = Color(0xFF1A1A2E);
  static const Color secondaryDark = Color(0xFF16213E);
  static const Color accentGold = Color(0xFFE6B17E);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color codeBackground = Color(0xFF2D2D44);
  
  // Fixed sizes - immune to system scaling
  static const double baseFontSize = 16.0;
  static const double headerSize = 28.0;
  static const double subHeaderSize = 22.0;
  static const double codeFontSize = 14.0;
  static const double toolbarHeight = 56.0;
  static const double slidePadding = 40.0;
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primaryDark,
      primaryColor: accentGold,
      
      // Typography with fixed sizes
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: headerSize,
          fontWeight: FontWeight.bold,
          color: textPrimary,
          fontFamily: 'Georgia',
        ),
        displayMedium: TextStyle(
          fontSize: subHeaderSize,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          fontFamily: 'Georgia',
        ),
        bodyLarge: TextStyle(
          fontSize: baseFontSize,
          color: textPrimary,
          fontFamily: 'Georgia',
          height: 1.6,
        ),
        bodyMedium: TextStyle(
          fontSize: baseFontSize,
          color: textSecondary,
          fontFamily: 'Georgia',
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: codeFontSize,
          fontFamily: 'Courier New',
          color: accentGold,
        ),
      ),
      
      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: secondaryDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          fontFamily: 'Georgia',
        ),
      ),
      
      // Card theme for slides
      cardTheme: CardThemeData(
        color: secondaryDark,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      
      // Input decoration for editor
      inputDecorationTheme: InputDecorationTheme(
        border: InputBorder.none,
        filled: true,
        fillColor: primaryDark,
        contentPadding: const EdgeInsets.all(20),
        hintStyle: TextStyle(
          // ignore: deprecated_member_use
          color: textSecondary.withOpacity(0.5),
          fontSize: baseFontSize,
          fontFamily: 'Trajan Pro',
        ),
      ),
    );
  }
}