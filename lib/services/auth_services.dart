import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Otentikasi sederhana, datanya disimpan lokal di perangkat.
class AuthService {
  static const _usersKey = 'users';
  static const _sessionKey = 'session';

  static String _hash(String password, String salt) =>
      sha256.convert(utf8.encode('$salt:$password')).toString();

  static Map<String, dynamic> _readUsers(SharedPreferences prefs) =>
      jsonDecode(prefs.getString(_usersKey) ?? '{}') as Map<String, dynamic>;

  /// Mengembalikan pesan error, atau null jika berhasil.
  static Future<String?> register(
      String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _readUsers(prefs);
    final key = email.trim().toLowerCase();
    if (users.containsKey(key)) return 'Email sudah terdaftar';

    final random = Random.secure();
    final salt = base64Encode(List.generate(16, (_) => random.nextInt(256)));
    users[key] = {
      'name': name.trim(),
      'salt': salt,
      'hash': _hash(password, salt),
    };
    await prefs.setString(_usersKey, jsonEncode(users));
    return null;
  }

  /// Mengembalikan pesan error, atau null jika berhasil.
  static Future<String?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final key = email.trim().toLowerCase();
    final user = _readUsers(prefs)[key];
    if (user == null || user['hash'] != _hash(password, user['salt'])) {
      return 'Email atau password salah';
    }
    await prefs.setString(_sessionKey, key);
    return null;
  }

  /// Nama user yang sedang login, atau null.
  static Future<String?> currentUserName() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_sessionKey);
    if (key == null) return null;
    return _readUsers(prefs)[key]?['name'] as String?;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
