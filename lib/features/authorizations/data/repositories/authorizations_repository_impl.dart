import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/authorization.dart';
import '../../domain/repositories/authorizations_repository.dart';
import '../data_sources/authorizations_remote_data_source.dart';

class AuthorizationsRepositoryImpl implements AuthorizationsRepository {
  final AuthorizationsRemoteDataSource _dataSource;
  const AuthorizationsRepositoryImpl(this._dataSource);

  @override
  Future<List<Authorization>> getAuthorizations({
    String? type,
    String? search,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getAuthorizations(
        type: type,
        search: search,
        page: page,
      );
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }

  @override
  Future<Authorization> getAuthorizationById(int id) async {
    try {
      return await _dataSource.getAuthorizationById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
