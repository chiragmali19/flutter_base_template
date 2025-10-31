import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/local_storage.dart';
import '../../core/utils/app_logger.dart';

/// User repository for managing user data
/// Example repository showing how to combine API and local storage
class UserRepository {
  final ApiService _apiService = ApiService();
  final LocalStorage _localStorage = LocalStorage();

  static const String _userKey = 'user_data';

  // Singleton pattern
  static final UserRepository _instance = UserRepository._internal();
  factory UserRepository() => _instance;
  UserRepository._internal();

  /// Fetch user from API
  Future<UserModel> fetchUser(String userId) async {
    try {
      final response = await _apiService.get('/users/$userId');
      final user = UserModel.fromJson(response);
      
      // Cache user data locally
      await _cacheUser(user);
      
      return user;
    } catch (e) {
      AppLogger.error('Failed to fetch user', error: e);
      
      // Try to get cached user data
      final cachedUser = getCachedUser();
      if (cachedUser != null) {
        AppLogger.info('Returning cached user data');
        return cachedUser;
      }
      
      rethrow;
    }
  }

  /// Create a new user
  Future<UserModel> createUser(Map<String, dynamic> userData) async {
    try {
      final response = await _apiService.post('/users', data: userData);
      final user = UserModel.fromJson(response);
      
      // Cache user data locally
      await _cacheUser(user);
      
      return user;
    } catch (e) {
      AppLogger.error('Failed to create user', error: e);
      rethrow;
    }
  }

  /// Update user
  Future<UserModel> updateUser(String userId, Map<String, dynamic> userData) async {
    try {
      final response = await _apiService.put('/users/$userId', data: userData);
      final user = UserModel.fromJson(response);
      
      // Update cached user data
      await _cacheUser(user);
      
      return user;
    } catch (e) {
      AppLogger.error('Failed to update user', error: e);
      rethrow;
    }
  }

  /// Delete user
  Future<void> deleteUser(String userId) async {
    try {
      await _apiService.delete('/users/$userId');
      
      // Clear cached user data
      await clearCachedUser();
    } catch (e) {
      AppLogger.error('Failed to delete user', error: e);
      rethrow;
    }
  }

  /// Cache user data locally
  Future<void> _cacheUser(UserModel user) async {
    try {
      final userJson = user.toJson();
      await _localStorage.saveString(_userKey, userJson.toString());
      AppLogger.info('User data cached');
    } catch (e) {
      AppLogger.error('Failed to cache user', error: e);
    }
  }

  /// Get cached user data
  UserModel? getCachedUser() {
    try {
      final userString = _localStorage.getString(_userKey);
      if (userString != null) {
        // In a real app, you would properly parse the JSON
        // This is a simplified example
        AppLogger.info('Retrieved cached user data');
        // return UserModel.fromJson(json.decode(userString));
      }
      return null;
    } catch (e) {
      AppLogger.error('Failed to get cached user', error: e);
      return null;
    }
  }

  /// Clear cached user data
  Future<void> clearCachedUser() async {
    try {
      await _localStorage.remove(_userKey);
      AppLogger.info('Cached user data cleared');
    } catch (e) {
      AppLogger.error('Failed to clear cached user', error: e);
    }
  }
}

