import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/documents_repository.dart';
import '../data_sources/documents_remote_data_source.dart';

class DocumentsRepositoryImpl implements DocumentsRepository {
  final DocumentsRemoteDataSource _dataSource;
  const DocumentsRepositoryImpl(this._dataSource);

  @override
  Future<List<Document>> getDocuments({
    String? docType,
    int? caseId,
    String? search,
    int page = 1,
  }) async {
    try {
      return await _dataSource.getDocuments(
        docType: docType,
        caseId: caseId,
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
  Future<Document> getDocumentById(int id) async {
    try {
      return await _dataSource.getDocumentById(id);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }
}
