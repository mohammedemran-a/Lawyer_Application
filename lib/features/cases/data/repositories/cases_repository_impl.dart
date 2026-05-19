import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/case.dart';
import '../../domain/repositories/cases_repository.dart';
import '../data_sources/cases_remote_data_source.dart';

class CasesRepositoryImpl implements CasesRepository {
  final CasesRemoteDataSource _dataSource;
  const CasesRepositoryImpl(this._dataSource);

  @override
  Future<List<Case>> getCases({
    String? status,
    String? category,
    String? search,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getCases(
        status: status,
        category: category,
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
  Future<Case> getCaseById(int id) async {
    try {
      return await _dataSource.getCaseById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
