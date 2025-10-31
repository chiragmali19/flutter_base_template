import 'package:flutter/foundation.dart';

/// App-wide logging utility
/// Provides consistent logging throughout the app
class AppLogger {
  AppLogger._();

  /// Log levels
  static const String _info = 'ℹ️ INFO';
  static const String _warning = '⚠️ WARNING';
  static const String _error = '❌ ERROR';
  static const String _debug = '🐛 DEBUG';
  static const String _success = '✅ SUCCESS';

  /// Logs an info message
  static void info(String message, {String? tag}) {
    _log(_info, message, tag: tag);
  }

  /// Logs a warning message
  static void warning(String message, {String? tag}) {
    _log(_warning, message, tag: tag);
  }

  /// Logs an error message
  static void error(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    _log(_error, message, tag: tag);
    if (error != null) {
      debugPrint('Error Details: $error');
    }
    if (stackTrace != null) {
      debugPrint('Stack Trace: $stackTrace');
    }
  }

  /// Logs a debug message (only in debug mode)
  static void debug(String message, {String? tag}) {
    if (kDebugMode) {
      _log(_debug, message, tag: tag);
    }
  }

  /// Logs a success message
  static void success(String message, {String? tag}) {
    _log(_success, message, tag: tag);
  }

  /// Internal log method
  static void _log(String level, String message, {String? tag}) {
    final timestamp = DateTime.now().toString().split('.')[0];
    final tagString = tag != null ? '[$tag]' : '';
    debugPrint('$timestamp $level $tagString $message');
  }

  /// Logs an API request
  static void logApiRequest(String method, String url, {Map<String, dynamic>? data}) {
    if (kDebugMode) {
      debugPrint('🌐 API REQUEST: $method $url');
      if (data != null) {
        debugPrint('📦 Data: $data');
      }
    }
  }

  /// Logs an API response
  static void logApiResponse(int statusCode, String url, {dynamic data}) {
    if (kDebugMode) {
      debugPrint('📨 API RESPONSE: $statusCode $url');
      if (data != null) {
        debugPrint('📦 Data: $data');
      }
    }
  }

  /// Logs navigation events
  static void logNavigation(String from, String to) {
    if (kDebugMode) {
      debugPrint('🧭 NAVIGATION: $from → $to');
    }
  }
}

