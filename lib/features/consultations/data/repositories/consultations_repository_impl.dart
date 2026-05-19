import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/repositories/consultations_repository.dart';
import '../data_sources/consultations_remote_data_source.dart';

class ConsultationsRepositoryImpl implements ConsultationsRepository {
  final ConsultationsRemoteDataSource _dataSource;
  const ConsultationsRepositoryImpl(this._dataSource);

  @override
  Future<List<Consultation>> getConsultations({
    String? status,
    String? type,
    String? stage,
    String? search,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getConsultations(
        status: status,
        type: type,
        stage: stage,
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
  Future<Consultation> getConsultationById(int id) async {
    try {
      return await _dataSource.getConsultationById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
