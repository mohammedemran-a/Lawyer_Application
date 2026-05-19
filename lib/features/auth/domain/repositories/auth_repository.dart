import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password, {String? userType});
  Future<void> logout();
  Future<User?> getCurrentUser();
  Future<bool> hasSession();
  Future<void> updateFcmToken(String token);
}
