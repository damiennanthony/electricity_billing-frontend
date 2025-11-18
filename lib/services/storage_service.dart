import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Keys for stored data
  static const String _tokenKey = 'jwt_token';
  static const String _accountNumberKey = 'account_number';
  static const String _usernameKey = 'username';

  // Save authentication data
  Future<void> saveAuthData({
    required String token,
    required String accountNumber,
    required String username,
  }) async {
    await Future.wait([
      _storage.write(key: _tokenKey, value: token),
      _storage.write(key: _accountNumberKey, value: accountNumber),
      _storage.write(key: _usernameKey, value: username),
    ]);
  }

  // Get JWT token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // Get account number
  Future<String?> getAccountNumber() async {
    return await _storage.read(key: _accountNumberKey);
  }

  // Get username
  Future<String?> getUsername() async {
    return await _storage.read(key: _usernameKey);
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // Clear all stored data (logout)
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Clear specific data
  Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }
}
