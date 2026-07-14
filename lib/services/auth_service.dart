import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

class AuthService {
  static const _userKey = 'registered_user';
  static const _passwordKey = 'registered_password';
  static const _rememberKey = 'remember_me';

  Future<void> register(AppUser user, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    await prefs.setString(_passwordKey, password);
  }

  Future<AppUser?> login(String email, String password, bool rememberMe) async {
    final prefs = await SharedPreferences.getInstance();
    final storedUser = prefs.getString(_userKey);
    final storedPassword = prefs.getString(_passwordKey);

    if (storedUser == null || storedPassword == null) {
      throw Exception('Please register before logging in');
    }

    final user = AppUser.fromJson(
      jsonDecode(storedUser) as Map<String, dynamic>,
    );
    if (user.email.toLowerCase() != email.toLowerCase() ||
        storedPassword != password) {
      throw Exception('Invalid email or password');
    }

    await prefs.setBool(_rememberKey, rememberMe);
    return user;
  }

  Future<AppUser?> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (!(prefs.getBool(_rememberKey) ?? false)) return null;
    final storedUser = prefs.getString(_userKey);
    if (storedUser == null) return null;
    return AppUser.fromJson(jsonDecode(storedUser) as Map<String, dynamic>);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_rememberKey, false);
  }
}
