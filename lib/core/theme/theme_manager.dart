// lib/core/theme/theme_manager.dart
import 'package:flutter/material.dart';
import 'app_theme.dart';

class ThemeManager extends ChangeNotifier {
  ThemeData _currentTheme = AppTheme.darkTheme;
  
  ThemeData get currentTheme => _currentTheme;
  
  void updateTheme(ThemeData newTheme) {
    _currentTheme = newTheme;
    notifyListeners();
  }
}