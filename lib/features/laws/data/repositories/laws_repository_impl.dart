import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/law.dart';
import '../../domain/repositories/laws_repository.dart';
import '../data_sources/laws_remote_data_source.dart';

class LawsRepositoryImpl implements LawsRepository {
  final LawsRemoteDataSource _dataSource;
  const LawsRepositoryImpl(this._dataSource);

  @override
  Future<List<Law>> getLaws({
    String? category,
    String? search,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getLaws(
        category: category,
        search: search,
        page: page,
      );
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } catch (e) {
      throw const ServerFailure(message: 'حدث خطأ غير متوقع');
    }
  }

  @override
  Future<Law> getLawById(int id) async {
    try {
      return await _dataSource.getLawById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } catch (e) {
      throw const ServerFailure(message: 'حدث خطأ غير متوقع');
    }
  }
}
