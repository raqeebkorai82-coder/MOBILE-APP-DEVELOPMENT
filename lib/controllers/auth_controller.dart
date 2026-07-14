import 'package:flutter/foundation.dart';

import '../models/app_enums.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  AuthController({AuthService? authService})
    : _authService = authService ?? AuthService();

  final AuthService _authService;
  AuthStateStatus status = AuthStateStatus.initial;
  AppUser? currentUser;
  String? errorMessage;

  bool get isAuthenticated => status == AuthStateStatus.authenticated;

  Future<void> restoreSession() async {
    currentUser = await _authService.restoreSession();
    status = currentUser == null
        ? AuthStateStatus.unauthenticated
        : AuthStateStatus.authenticated;
  }

  Future<bool> register(AppUser user, String password) async {
    status = AuthStateStatus.loading;
    notifyListeners();
    await _authService.register(user, password);
    status = AuthStateStatus.unauthenticated;
    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password, bool rememberMe) async {
    status = AuthStateStatus.loading;
    errorMessage = null;
    notifyListeners();
    try {
      currentUser = await _authService.login(email, password, rememberMe);
      status = AuthStateStatus.authenticated;
      notifyListeners();
      return true;
    } catch (error) {
      errorMessage = error.toString().replaceFirst('Exception: ', '');
      status = AuthStateStatus.error;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    currentUser = null;
    status = AuthStateStatus.unauthenticated;
    notifyListeners();
  }
}
