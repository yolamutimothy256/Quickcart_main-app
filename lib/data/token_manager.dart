import 'package:shared_preferences/shared_preferences.dart';

class TokenManager {
  static SharedPreferences? _prefs;
  
  static const String _keyToken = 'auth_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';
  static const String _keyOnboardingCompleted = 'onboarding_completed';
  
  static Future<void> initialize(SharedPreferences prefs) async {
    _prefs = prefs;
  }
  
  static void saveToken(String token) {
    _prefs?.setString(_keyToken, token);
  }
  
  static String? getToken() {
    return _prefs?.getString(_keyToken);
  }
  
  static void saveUser(int userId, String userName, String userEmail) {
    _prefs?.setInt(_keyUserId, userId);
    _prefs?.setString(_keyUserName, userName);
    _prefs?.setString(_keyUserEmail, userEmail);
  }
  
  static int? getUserId() {
    return _prefs?.getInt(_keyUserId);
  }
  
  static String? getUserName() {
    return _prefs?.getString(_keyUserName);
  }
  
  static String? getUserEmail() {
    return _prefs?.getString(_keyUserEmail);
  }
  
  static void clear() {
    _prefs?.clear();
  }
  
  static bool get isLoggedIn => getToken() != null;
  
  static void setOnboardingCompleted(bool completed) {
    _prefs?.setBool(_keyOnboardingCompleted, completed);
  }
  
  static bool get isOnboardingCompleted => _prefs?.getBool(_keyOnboardingCompleted) ?? false;
}

