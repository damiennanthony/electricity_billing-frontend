import 'dart:convert';
import 'package:http/http.dart' as http;
import '../helpers/api_config.dart';
import '../models/auth_models.dart';

class AuthService {
  // Register a new user
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.register)),
        headers: ApiConfig.getHeaders(),
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(jsonDecode(response.body));
      } else {
        // Handle error response
        try {
          final errorData = jsonDecode(response.body);
          return AuthResponse.fromJson(errorData);
        } catch (e) {
          return AuthResponse(
            message: 'Registration failed with status ${response.statusCode}',
          );
        }
      }
    } catch (e) {
      return AuthResponse(
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  // Login user
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.login)),
        headers: ApiConfig.getHeaders(),
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        return AuthResponse.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        // Unauthorized - invalid credentials
        try {
          final errorData = jsonDecode(response.body);
          return AuthResponse.fromJson(errorData);
        } catch (e) {
          return AuthResponse(
            message: 'Invalid credentials',
          );
        }
      } else {
        return AuthResponse(
          message: 'Login failed with status ${response.statusCode}',
        );
      }
    } catch (e) {
      return AuthResponse(
        message: 'Network error: ${e.toString()}',
      );
    }
  }
}
