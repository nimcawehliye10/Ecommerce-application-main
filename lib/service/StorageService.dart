import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // Save user data (token, isLogin, id, fullname, phone, email, role)
  static Future<void> saveUserData({
    required String token,
    required bool isLogin,
    required String id,
    required String fullname,
    required String phone,
    required String email,
    required String role,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    await prefs.setBool('isLogin', isLogin);
    await prefs.setString('id', id);
    await prefs.setString('fullname', fullname);
    await prefs.setString('phone', phone);
    await prefs.setString('email', email);
    await prefs.setString('role', role);
  }

  // Get user data as a map
  static Future<Map<String, dynamic>> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'token': prefs.getString('token'),
      'isLogin': prefs.getBool('isLogin') ?? false,
      'id': prefs.getString('id'),
      'fullname': prefs.getString('fullname'),
      'phone': prefs.getString('phone'),
      'email': prefs.getString('email'),
      'role': prefs.getString('role'),
    };
  }

  // Clear all user data (for logout)
  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('isLogin');
    await prefs.remove('id');
    await prefs.remove('fullname');
    await prefs.remove('phone');
    await prefs.remove('email');
    await prefs.remove('role');
  }

  // Update a single user field dynamically
  static Future<void> updateUserField(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else {
      throw Exception('Unsupported value type');
    }
  }
} 