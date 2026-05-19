import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;
  const LoginUseCase(this._repository);

  Future<User> call(String email, String password, {String? userType}) {
    return _repository.login(email, password, userType: userType);
  }
}
