import '../entities/document.dart';
import '../repositories/documents_repository.dart';

class GetDocumentsUseCase {
  final DocumentsRepository _repository;
  const GetDocumentsUseCase(this._repository);

  Future<List<Document>> call({
    String? docType,
    int? caseId,
    String? search,
    int page = 1,
  }) {
    return _repository.getDocuments(
      docType: docType,
      caseId: caseId,
      search: search,
      page: page,
    );
  }
}

class GetDocumentByIdUseCase {
  final DocumentsRepository _repository;
  const GetDocumentByIdUseCase(this._repository);

  Future<Document> call(int id) => _repository.getDocumentById(id);
}
