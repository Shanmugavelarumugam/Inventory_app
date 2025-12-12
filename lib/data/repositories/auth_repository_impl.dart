import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:inventory_management/core/services/api_client.dart';
import 'package:inventory_management/data/datasources/remote/auth_remote_datasource.dart';
import 'package:inventory_management/domain/entities/user_entity.dart';
import 'package:inventory_management/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences preferences;
  final ApiClient apiClient;

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.preferences,
    required this.apiClient,
  });

  @override
  Future<UserEntity> login(String email, String password) async {
    final authResponse = await remoteDataSource.login(email, password);

    // Save token
    await saveToken(authResponse.token);

    // Save user data
    final userJson = jsonEncode(authResponse.user.toJson());
    await preferences.setString(_userKey, userJson);

    return authResponse.user.toEntity();
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
    } catch (e) {
      print('Logout API error: $e');
      // Continue with local logout even if API fails
    }

    await clearToken();
    await preferences.remove(_userKey);
  }

  @override
  Future<String> getToken() async {
    return preferences.getString(_tokenKey) ?? '';
  }

  @override
  Future<void> saveToken(String token) async {
    await preferences.setString(_tokenKey, token);
    apiClient.setAuthToken(token);
  }

  @override
  Future<void> clearToken() async {
    apiClient.clearAuthToken();
    await preferences.remove(_tokenKey);
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token.isNotEmpty;
  }

  Future<UserEntity?> getCachedUser() async {
    final userJson = preferences.getString(_userKey);
    if (userJson != null) {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      // You'll need to create a UserEntity from the map
      // This depends on your UserModel structure
    }
    return null;
  }
}
