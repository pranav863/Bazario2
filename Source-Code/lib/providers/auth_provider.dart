import 'package:flutter/foundation.dart';

import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? authService})
      : _authService = authService ?? const AuthService();

  final AuthService _authService;

  AppUser? _currentUser;
  bool _isInitialized = false;
  bool _onboardingDone = false;
  bool _isLoading = false;
  String? _errorMessage;

  AppUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isInitialized => _isInitialized;
  bool get onboardingDone => _onboardingDone;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> init() async {
    _onboardingDone = await _authService.isOnboardingDone();
    _currentUser = await _authService.getCurrentUser();
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboardingDone = true;
    await _authService.markOnboardingDone();
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.register(
      AppUser(name: name, email: email, phone: phone, password: password),
    );
    _isLoading = false;
    if (result.success) {
      _currentUser = result.user;
    } else {
      _errorMessage = result.error;
    }
    notifyListeners();
    return result.success;
  }

  Future<bool> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.login(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
    _isLoading = false;
    if (result.success) {
      _currentUser = result.user;
    } else {
      _errorMessage = result.error;
    }
    notifyListeners();
    return result.success;
  }

  Future<bool> updateProfile({
    required String name,
    required String phone,
  }) async {
    final user = _currentUser;
    if (user == null) return false;
    final updated = await _authService.updateProfile(
      email: user.email,
      name: name,
      phone: phone,
    );
    if (updated != null) {
      _currentUser = updated;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }
}
