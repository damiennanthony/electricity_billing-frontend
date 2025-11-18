class ApiConfig {
  // Base URL for the backend API
  
  static const String baseUrl = 'http://10.0.2.2:8080';

  // Auth endpoints
  static const String register = '/api/auth/register';
  static const String login = '/api/auth/login';

  // Usage endpoints
  static const String addUsage = '/api/usage';
  static const String dashboard = '/api/usage/dashboard';
  static String monthlyUrl(int year, int month) => '/api/usage/monthly/$year/$month';
  static const String dailyUsage = '/api/usage/daily';
  static String dailyUsageDays(int days) => '/api/usage/daily/$days';
  static String monthlyRecords(int year, int month) => '/api/usage/monthly/$year/$month/records';

  // Analytics endpoints
  static const String dailyChart = '/api/analytics/charts/daily';
  static const String monthlyChart = '/api/analytics/charts/monthly';
  static const String billingTiersChart = '/api/analytics/charts/billing-tiers';

  // Profile endpoints
  static const String profile = '/api/profile';

  // Admin endpoints (optional)
  static const String adminAddUsage = '/api/admin/usage';
  static const String adminUsers = '/api/admin/users';
  static String adminUserByAccount(String accountNumber) => '/api/admin/users/$accountNumber';

  // Full URL builder
  static String getFullUrl(String endpoint) {
    return '$baseUrl$endpoint';
  }

  // Common headers
  static Map<String, String> getHeaders({String? token}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }
}