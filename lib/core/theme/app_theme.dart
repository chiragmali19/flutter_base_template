import 'package:flutter/material.dart';
import 'light_theme.dart';
import 'dark_theme.dart';

/// App theme management
/// Central place to access light and dark themes
class AppTheme {
  AppTheme._();

  /// Light theme configuration
  static ThemeData get lightTheme => LightTheme.theme;

  /// Dark theme configuration
  static ThemeData get darkTheme => DarkTheme.theme;

  /// Get theme mode based on system settings
  static ThemeMode get themeMode => ThemeMode.system;
}

