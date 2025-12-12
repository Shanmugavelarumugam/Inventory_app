import 'dart:convert';
import 'package:inventory_management/core/constants/api_endpoints.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    try {
      final response = await apiClient.post(
        ApiEndpoints.login.replaceFirst(apiClient.baseUrl, ''),
        {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        return AuthResponseModel.fromJson(jsonResponse);
      } else if (response.statusCode == 401) {
        throw Exception('Invalid credentials');
      } else if (response.statusCode == 400) {
        throw Exception('Bad request. Please check your input.');
      } else {
        throw Exception(
          'Login failed with status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await apiClient.get(
        ApiEndpoints.logout.replaceFirst(apiClient.baseUrl, ''),
      );
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }
}
