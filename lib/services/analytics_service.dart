import 'dart:convert';
import 'package:http/http.dart' as http;
import '../helpers/api_config.dart';
import '../models/analytics_models.dart';
import 'storage_service.dart';

class AnalyticsService {
  final StorageService _storage = StorageService();

  // Get daily chart data (last 7 days)
  Future<List<DailyChartData>> getDailyChartData() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.dailyChart)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => DailyChartData.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load daily chart data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading daily chart data: ${e.toString()}');
    }
  }

  // Get monthly chart data (last 6 months)
  Future<List<MonthlyChartData>> getMonthlyChartData() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.monthlyChart)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => MonthlyChartData.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load monthly chart data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading monthly chart data: ${e.toString()}');
    }
  }

  // Get billing tier chart data (pie chart)
  Future<List<BillingTierData>> getBillingTierData() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.billingTiersChart)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => BillingTierData.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load billing tier data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading billing tier data: ${e.toString()}');
    }
  }
}
