import 'package:inventory_management/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<void> logout();
  Future<String> getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
  Future<bool> isLoggedIn();
}
