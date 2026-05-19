import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/case_model.dart';

class CasesRemoteDataSource {
  final ApiClient _client;
  const CasesRemoteDataSource(this._client);

  Future<List<CaseModel>> getCases({
    String? status,
    String? category,
    String? search,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.cases,
        queryParameters: {
          if (status != null) 'status': status,
          if (category != null) 'category': category,
          if (search != null) 'search': search,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => CaseModel.fromJson(e)).toList();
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

  Future<CaseModel> getCaseById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.caseById(id));
      return CaseModel.fromJson(response.data['data'] ?? response.data);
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
