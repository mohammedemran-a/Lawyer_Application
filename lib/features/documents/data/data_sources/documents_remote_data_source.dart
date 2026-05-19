import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/document_model.dart';

class DocumentsRemoteDataSource {
  final ApiClient _client;
  const DocumentsRemoteDataSource(this._client);

  Future<List<DocumentModel>> getDocuments({
    String? docType,
    int? caseId,
    String? search,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.documents,
        queryParameters: {
          if (docType != null) 'doc_type': docType,
          if (caseId != null) 'case_id': caseId,
          if (search != null) 'search': search,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => DocumentModel.fromJson(e)).toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw const UnauthorizedException();
      final message =
          e.response?.data?['message'] as String? ?? 'حدث خطأ غير متوقع';
      throw ServerException(
        message: message,
        statusCode: e.response?.statusCode,
      );
    } catch (_) {
      throw const NetworkException();
    }
  }

  Future<DocumentModel> getDocumentById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.documentById(id));
      return DocumentModel.fromJson(response.data['data'] ?? response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw const UnauthorizedException();
      final message =
          e.response?.data?['message'] as String? ?? 'حدث خطأ غير متوقع';
      throw ServerException(
        message: message,
        statusCode: e.response?.statusCode,
      );
    } catch (_) {
      throw const NetworkException();
    }
  }
}
