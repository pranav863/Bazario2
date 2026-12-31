import 'dart:convert';

import '../models/user.dart';
import 'storage_service.dart';

class AuthResult {
  const AuthResult({required this.success, this.user, this.error});

  final bool success;
  final AppUser? user;
  final String? error;
}

class AuthService {
  const AuthService({this.storage = const StorageService()});

  static const String _usersKey = 'bazario_registered_users';
  static const String _sessionKey = 'bazario_current_session';
  static const String _onboardingKey = 'bazario_onboarding_done';

  final StorageService storage;

  Future<List<AppUser>> _loadUsers() async {
    final raw = await storage.readString(_usersKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => AppUser.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveUsers(List<AppUser> users) async {
    final encoded = jsonEncode(users.map((u) => u.toJson()).toList());
    await storage.saveString(_usersKey, encoded);
  }

  Future<AuthResult> register(AppUser user) async {
    final users = await _loadUsers();
    final email = user.email.trim().toLowerCase();
    final exists = users.any((u) => u.email.toLowerCase() == email);
    if (exists) {
      return const AuthResult(
        success: false,
        error: 'An account with this email already exists.',
      );
    }

    final normalized = AppUser(
      name: user.name.trim(),
      email: email,
      phone: user.phone.trim(),
      password: user.password,
    );
    users.add(normalized);
    await _saveUsers(users);
    await storage.saveString(_sessionKey, normalized.email);
    return AuthResult(success: true, user: normalized);
  }

  Future<AuthResult> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final users = await _loadUsers();
    final normalizedEmail = email.trim().toLowerCase();
    final match = users.where((u) => u.email.toLowerCase() == normalizedEmail);

    if (match.isEmpty) {
      return const AuthResult(
        success: false,
        error: 'No account found for this email. Please register first.',
      );
    }

    final user = match.first;
    if (user.password != password) {
      return const AuthResult(
        success: false,
        error: 'Incorrect password. Please try again.',
      );
    }

    if (rememberMe) {
      await storage.saveString(_sessionKey, user.email);
    } else {
      await storage.remove(_sessionKey);
    }
    return AuthResult(success: true, user: user);
  }

  Future<AppUser?> getCurrentUser() async {
    final sessionEmail = await storage.readString(_sessionKey);
    if (sessionEmail == null || sessionEmail.isEmpty) return null;
    final users = await _loadUsers();
    for (final user in users) {
      if (user.email.toLowerCase() == sessionEmail.toLowerCase()) {
        return user;
      }
    }
    return null;
  }

  Future<AppUser?> updateProfile({
    required String email,
    required String name,
    required String phone,
  }) async {
    final users = await _loadUsers();
    final normalizedEmail = email.trim().toLowerCase();
    final index = users.indexWhere(
      (u) => u.email.toLowerCase() == normalizedEmail,
    );
    if (index < 0) return null;

    final existing = users[index];
    final updated = AppUser(
      name: name.trim(),
      email: existing.email,
      phone: phone.trim(),
      password: existing.password,
    );
    users[index] = updated;
    await _saveUsers(users);
    return updated;
  }

  Future<void> logout() async {
    await storage.remove(_sessionKey);
  }

  Future<bool> isOnboardingDone() async {
    final raw = await storage.readString(_onboardingKey);
    return raw == 'true';
  }

  Future<void> markOnboardingDone() async {
    await storage.saveString(_onboardingKey, 'true');
  }
}
