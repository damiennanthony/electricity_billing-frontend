import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../models/auth_models.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final StorageService _storage = StorageService();

  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _accountNumber;
  String? _username;
  String? _errorMessage;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get accountNumber => _accountNumber;
  String? get username => _username;
  String? get errorMessage => _errorMessage;

  // Check if user is already logged in on app start
  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      final isLoggedIn = await _storage.isLoggedIn();
      if (isLoggedIn) {
        _accountNumber = await _storage.getAccountNumber();
        _username = await _storage.getUsername();
        _isAuthenticated = true;
      } else {
        _isAuthenticated = false;
      }
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = 'Error checking authentication status';
    }

    _isLoading = false;
    notifyListeners();
  }

  // Register new user
  Future<bool> register({
    required String accountNumber,
    required String username,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = RegisterRequest(
        accountNumber: accountNumber,
        username: username,
        password: password,
      );

      final response = await _authService.register(request);

      if (response.isSuccess) {
        // Registration successful
        _errorMessage = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        // Registration failed
        _errorMessage = response.message ?? 'Registration failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Registration error: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Login user
  Future<bool> login({
    required String accountNumber,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final request = LoginRequest(
        accountNumber: accountNumber,
        password: password,
      );

      final response = await _authService.login(request);

      if (response.isSuccess && response.token != null) {
        // Login successful - save auth data
        await _storage.saveAuthData(
          token: response.token!,
          accountNumber: response.accountNumber!,
          username: response.username!,
        );

        _isAuthenticated = true;
        _accountNumber = response.accountNumber;
        _username = response.username;
        _errorMessage = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        // Login failed
        _errorMessage = response.message ?? 'Invalid credentials';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Login error: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout user
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _storage.clearAll();
      _isAuthenticated = false;
      _accountNumber = null;
      _username = null;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Error during logout';
    }

    _isLoading = false;
    notifyListeners();
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
