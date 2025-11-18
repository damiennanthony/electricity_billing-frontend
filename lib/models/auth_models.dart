// Authentication Models

class RegisterRequest {
  final String accountNumber;
  final String username;
  final String password;

  RegisterRequest({
    required this.accountNumber,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'accountNumber': accountNumber,
      'username': username,
      'password': password,
    };
  }
}

class LoginRequest {
  final String accountNumber;
  final String password;

  LoginRequest({
    required this.accountNumber,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'accountNumber': accountNumber,
      'password': password,
    };
  }
}

class AuthResponse {
  final String? token;
  final String? accountNumber;
  final String? username;
  final String? message;

  AuthResponse({
    this.token,
    this.accountNumber,
    this.username,
    this.message,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'] as String?,
      accountNumber: json['accountNumber'] as String?,
      username: json['username'] as String?,
      message: json['message'] as String?,
    );
  }

  bool get isSuccess => token != null && token!.isNotEmpty;
}
