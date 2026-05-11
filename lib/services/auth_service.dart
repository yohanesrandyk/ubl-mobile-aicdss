import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/api_client.dart';
import '../models/user.dart';

const _tokenKey = 'access_token';
const _pinKey = 'user_pin';

class AuthService {
  AuthService(this._client, this._storage);

  final ApiClient _client;
  final FlutterSecureStorage _storage;

  // ── Password ─────────────────────────────────────────────────

  Future<User> login(String username, String password) async {
    final res = await _client.dio.post(
      'auth/login',
      data: {'username': username, 'password': password},
    );
    final wrapped = res.data as Map<String, dynamic>;
    final token = AuthToken.fromJson(wrapped['data'] as Map<String, dynamic>);
    await _storage.write(key: _tokenKey, value: token.token);
    return _fetchMe();
  }

  Future<void> logout() async {
    await _storage.deleteAll();
  }

  Future<void> register(
      String username, String email, String password) async {
    await _client.dio.post('users', data: {
      'username': username,
      'email': email,
      'password': password,
    });
  }

  // ── PIN ───────────────────────────────────────────────────────

  Future<bool> hasPin() async =>
      await _storage.read(key: _pinKey) != null;

  Future<void> setupPin(String pin) async =>
      await _storage.write(key: _pinKey, value: pin);

  Future<void> clearPin() async =>
      await _storage.delete(key: _pinKey);

  Future<User> loginWithPin(String pin) async {
    final stored = await _storage.read(key: _pinKey);
    if (stored == null) throw Exception('PIN not set up');
    if (stored != pin) throw Exception('Incorrect PIN');
    return _fetchMe();
  }

  // ── Biometric ─────────────────────────────────────────────────

  Future<User> loginWithBiometric() async {
    final token = await _storage.read(key: _tokenKey);
    if (token == null) {
      throw Exception('No saved session. Please sign in with password first.');
    }
    return _fetchMe();
  }

  // ── Session ───────────────────────────────────────────────────

  Future<bool> hasSession() async =>
      await _storage.read(key: _tokenKey) != null;

  Future<User> getMe() async {
    final token = await _storage.read(key: _tokenKey);
    if (token == null) throw Exception('Not authenticated');
    return _fetchMe();
  }

  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null;
  }

  Future<User> _fetchMe() async {
    final res = await _client.dio.get('users/me');
    final wrapped = res.data as Map<String, dynamic>;
    return User.fromJson(wrapped['data'] as Map<String, dynamic>);
  }
}
