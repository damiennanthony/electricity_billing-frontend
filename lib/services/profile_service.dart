import 'dart:convert';
import 'package:http/http.dart' as http;
import '../helpers/api_config.dart';
import '../models/profile_models.dart';
import 'storage_service.dart';

class ProfileService {
  final StorageService _storage = StorageService();

  // Get user profile
  Future<ProfileResponse> getProfile() async {
    try {
      final token = await _storage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse(ApiConfig.getFullUrl(ApiConfig.profile)),
        headers: ApiConfig.getHeaders(token: token),
      );

      if (response.statusCode == 200) {
        return ProfileResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load profile: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error loading profile: ${e.toString()}');
    }
  }
}
