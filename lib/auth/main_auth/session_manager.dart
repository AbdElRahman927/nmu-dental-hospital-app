import 'package:shared_preferences/shared_preferences.dart';
import 'package:dentist_hospital_system/auth/main_auth/user_role.dart';

class SessionManager {
  static const _isLoggedInKey = "is_logged_in";
  static const _roleKey = "user_role";

  static Future<void> saveSession(UserRole role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, true);
    await prefs.setString(_roleKey, role.name);
  }

  static Future<UserRole?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();
    final roleString = prefs.getString(_roleKey);

    if (roleString == null) return null;

    for (final role in UserRole.values) {
      if (role.name == roleString) return role;
    }
    return null;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
