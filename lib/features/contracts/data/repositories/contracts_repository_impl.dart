import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/contract.dart';
import '../../domain/repositories/contracts_repository.dart';
import '../data_sources/contracts_remote_data_source.dart';

class ContractsRepositoryImpl implements ContractsRepository {
  final ContractsRemoteDataSource _dataSource;
  const ContractsRepositoryImpl(this._dataSource);

  @override
  Future<List<Contract>> getContracts({
    String? status,
    String? contractType,
    String? search,
    bool expiringSoon = false,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getContracts(
        status: status,
        contractType: contractType,
        search: search,
        expiringSoon: expiringSoon,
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
  Future<Contract> getContractById(int id) async {
    try {
      return await _dataSource.getContractById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
