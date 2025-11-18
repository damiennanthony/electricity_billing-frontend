import 'dart:convert';
import 'package:http/http.dart' as http;
import '../helpers/api_config.dart';
import '../models/usage_models.dart';
import 'storage_service.dart';

class UsageService {
  final StorageService _storage = StorageService();

  // Add usage record
  Future<UsageRecordResponse?> addUsage(UsageRecordRequest request) async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.post(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.addUsage)),
        headers: ApiConfig.getHeaders(token: token),
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        return UsageRecordResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to add usage: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error adding usage: ${e.toString()}');
    }
  }

  // Get dashboard summary for current month
  Future<DashboardSummary> getDashboard() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.dashboard)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        return DashboardSummary.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load dashboard: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading dashboard: ${e.toString()}');
    }
  }

  // Get monthly summary for specific year and month
  Future<DashboardSummary> getMonthlySummary(int year, int month) async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.monthlyUrl(year, month))),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        return DashboardSummary.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load monthly summary: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading monthly summary: ${e.toString()}');
    }
  }

  // Get daily usage for last 7 days
  Future<List<UsageRecordResponse>> getDailyUsage() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.dailyUsage)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UsageRecordResponse.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load daily usage: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading daily usage: ${e.toString()}');
    }
  }

  // Get daily usage for specific number of days
  Future<List<UsageRecordResponse>> getDailyUsageForDays(int days) async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.dailyUsageDays(days))),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UsageRecordResponse.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load daily usage: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading daily usage: ${e.toString()}');
    }
  }

  // Get monthly usage records
  Future<List<UsageRecordResponse>> getMonthlyRecords(int year, int month) async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.monthlyRecords(year, month))),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UsageRecordResponse.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load monthly records: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading monthly records: ${e.toString()}');
    }
  }
}
