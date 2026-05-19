import '../entities/authorization.dart';
import '../repositories/authorizations_repository.dart';

class GetAuthorizationsUseCase {
  final AuthorizationsRepository _repository;
  const GetAuthorizationsUseCase(this._repository);

  Future<List<Authorization>> call({
    String? type,
    String? search,
    int page = 1,
  }) {
    return _repository.getAuthorizations(
      type: type,
      search: search,
      page: page,
    );
  }
}

class GetAuthorizationByIdUseCase {
  final AuthorizationsRepository _repository;
  const GetAuthorizationByIdUseCase(this._repository);

  Future<Authorization> call(int id) => _repository.getAuthorizationById(id);
}
