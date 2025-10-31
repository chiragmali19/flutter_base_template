import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/app_logger.dart';

/// Local storage service for persisting data
/// Example service showing how to use SharedPreferences
class LocalStorage {
  // Singleton pattern
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    AppLogger.info('LocalStorage initialized');
  }

  /// Save string value
  Future<bool> saveString(String key, String value) async {
    try {
      return await _prefs?.setString(key, value) ?? false;
    } catch (e) {
      AppLogger.error('Failed to save string', error: e);
      return false;
    }
  }

  /// Get string value
  String? getString(String key) {
    try {
      return _prefs?.getString(key);
    } catch (e) {
      AppLogger.error('Failed to get string', error: e);
      return null;
    }
  }

  /// Save int value
  Future<bool> saveInt(String key, int value) async {
    try {
      return await _prefs?.setInt(key, value) ?? false;
    } catch (e) {
      AppLogger.error('Failed to save int', error: e);
      return false;
    }
  }

  /// Get int value
  int? getInt(String key) {
    try {
      return _prefs?.getInt(key);
    } catch (e) {
      AppLogger.error('Failed to get int', error: e);
      return null;
    }
  }

  /// Save bool value
  Future<bool> saveBool(String key, bool value) async {
    try {
      return await _prefs?.setBool(key, value) ?? false;
    } catch (e) {
      AppLogger.error('Failed to save bool', error: e);
      return false;
    }
  }

  /// Get bool value
  bool? getBool(String key) {
    try {
      return _prefs?.getBool(key);
    } catch (e) {
      AppLogger.error('Failed to get bool', error: e);
      return null;
    }
  }

  /// Save double value
  Future<bool> saveDouble(String key, double value) async {
    try {
      return await _prefs?.setDouble(key, value) ?? false;
    } catch (e) {
      AppLogger.error('Failed to save double', error: e);
      return false;
    }
  }

  /// Get double value
  double? getDouble(String key) {
    try {
      return _prefs?.getDouble(key);
    } catch (e) {
      AppLogger.error('Failed to get double', error: e);
      return null;
    }
  }

  /// Save list of strings
  Future<bool> saveStringList(String key, List<String> value) async {
    try {
      return await _prefs?.setStringList(key, value) ?? false;
    } catch (e) {
      AppLogger.error('Failed to save string list', error: e);
      return false;
    }
  }

  /// Get list of strings
  List<String>? getStringList(String key) {
    try {
      return _prefs?.getStringList(key);
    } catch (e) {
      AppLogger.error('Failed to get string list', error: e);
      return null;
    }
  }

  /// Remove a key
  Future<bool> remove(String key) async {
    try {
      return await _prefs?.remove(key) ?? false;
    } catch (e) {
      AppLogger.error('Failed to remove key', error: e);
      return false;
    }
  }

  /// Clear all data
  Future<bool> clear() async {
    try {
      return await _prefs?.clear() ?? false;
    } catch (e) {
      AppLogger.error('Failed to clear storage', error: e);
      return false;
    }
  }

  /// Check if key exists
  bool containsKey(String key) {
    return _prefs?.containsKey(key) ?? false;
  }

  /// Get all keys
  Set<String> getKeys() {
    return _prefs?.getKeys() ?? {};
  }
}

