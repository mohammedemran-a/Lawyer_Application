import '../entities/document.dart';

abstract class DocumentsRepository {
  Future<List<Document>> getDocuments({
    String? docType,
    int? caseId,
    String? search,
    int page = 1,
  });

  Future<Document> getDocumentById(int id);
}
