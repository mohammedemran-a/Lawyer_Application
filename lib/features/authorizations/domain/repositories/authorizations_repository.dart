import '../entities/authorization.dart';

abstract class AuthorizationsRepository {
  Future<List<Authorization>> getAuthorizations({
    String? type,
    String? search,
    int page = 1,
  });

  Future<Authorization> getAuthorizationById(int id);
}
