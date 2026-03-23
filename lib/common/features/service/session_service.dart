import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionService {
  final _storage = const FlutterSecureStorage();

  static const _keyIsLoggedIn = 'user_logged_in_status';
  static const _keyUserEmail = 'saved_user_email';

  // Call this when login is successful
  Future<void> saveSession(String email) async {
    await _storage.write(key: _keyIsLoggedIn, value: 'true');
    await _storage.write(key: _keyUserEmail, value: email);
  }

  // Call this during logout
  Future<void> clearSession() async {
    await _storage.deleteAll();
  }

  // Check if session exists
  Future<bool> isLoggedIn() async {
    String? status = await _storage.read(key: _keyIsLoggedIn);
    return status == 'true';
  }

  // Retrieve email after restart
  Future<String?> getSavedEmail() async {
    return await _storage.read(key: _keyUserEmail);
  }
}
