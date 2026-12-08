import 'dart:convert';

import 'package:lab_01/domain/entities/app_user.dart';
import 'package:lab_01/domain/exceptions/auth_exception.dart';
import 'package:lab_01/domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores the users on the device with shared_preferences.
class LocalAuthRepository implements IAuthRepository {
  /// Creates the repository.
  LocalAuthRepository(this._prefs);

  static const String _usersKey = 'users';
  static const String _sessionKey = 'session_email';

  final SharedPreferencesAsync _prefs;

  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final String login = email.trim().toLowerCase();
    final List<Map<String, dynamic>> users = await _readUsers();
    if (users.any((Map<String, dynamic> user) => user['email'] == login)) {
      throw const AuthException('Користувач із такою поштою вже існує');
    }
    users.add(<String, dynamic>{
      'name': name.trim(),
      'email': login,
      'password': password,
    });
    await _prefs.setString(_usersKey, jsonEncode(users));
    await _prefs.setString(_sessionKey, login);
    return AppUser(name: name.trim(), email: login);
  }

  @override
  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    final String login = email.trim().toLowerCase();
    final List<Map<String, dynamic>> users = await _readUsers();
    for (final Map<String, dynamic> user in users) {
      if (user['email'] == login && user['password'] == password) {
        await _prefs.setString(_sessionKey, login);
        return _toUser(user);
      }
    }
    throw const AuthException('Невірна пошта або пароль');
  }

  @override
  Future<AppUser?> currentUser() async {
    final String? login = await _prefs.getString(_sessionKey);
    if (login == null) {
      return null;
    }
    final List<Map<String, dynamic>> users = await _readUsers();
    for (final Map<String, dynamic> user in users) {
      if (user['email'] == login) {
        return _toUser(user);
      }
    }
    return null;
  }

  @override
  Future<void> logout() => _prefs.remove(_sessionKey);

  Future<List<Map<String, dynamic>>> _readUsers() async {
    final String? raw = await _prefs.getString(_usersKey);
    if (raw == null) {
      return <Map<String, dynamic>>[];
    }
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>().toList();
  }

  AppUser _toUser(Map<String, dynamic> user) {
    return AppUser(
      name: user['name'] as String,
      email: user['email'] as String,
    );
  }
}
