import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/hearing.dart';
import '../../domain/repositories/hearings_repository.dart';
import '../data_sources/hearings_remote_data_source.dart';

class HearingsRepositoryImpl implements HearingsRepository {
  final HearingsRemoteDataSource _dataSource;
  const HearingsRepositoryImpl(this._dataSource);

  @override
  Future<List<Hearing>> getHearings({
    int? caseId,
    String? from,
    String? until,
    bool upcomingOnly = false,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getHearings(
        caseId: caseId,
        from: from,
        until: until,
        upcomingOnly: upcomingOnly,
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
  Future<Hearing> getHearingById(int id) async {
    try {
      return await _dataSource.getHearingById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
