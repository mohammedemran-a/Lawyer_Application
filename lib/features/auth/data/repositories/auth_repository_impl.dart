import '../../../../core/storage/token_storage.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource;
  const AuthRepositoryImpl(this._dataSource);

  @override
  Future<User> login(String email, String password, {String? userType}) async {
    try {
      return await _dataSource.login(email, password, userType: userType);
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }

  @override
  Future<void> logout() => _dataSource.logout();

  @override
  Future<User?> getCurrentUser() async {
    final json = await TokenStorage.getUser();
    if (json == null) return null;
    return UserModel.fromJson(json);
  }

  @override
  Future<bool> hasSession() => TokenStorage.hasToken();

  @override
  Future<void> updateFcmToken(String token) =>
      _dataSource.updateFcmToken(token);
}
