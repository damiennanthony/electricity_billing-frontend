// Profile Models

class ProfileResponse {
  final String accountNumber;
  final String username;
  final String role;
  final String createdAt;

  ProfileResponse({
    required this.accountNumber,
    required this.username,
    required this.role,
    required this.createdAt,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      accountNumber: json['accountNumber'] as String,
      username: json['username'] as String,
      role: json['role'] as String,
      createdAt: json['createdAt'] as String,
    );
  }
}
