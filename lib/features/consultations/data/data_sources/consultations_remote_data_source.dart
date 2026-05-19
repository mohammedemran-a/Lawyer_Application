import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/consultation_model.dart';

class ConsultationsRemoteDataSource {
  final ApiClient _client;
  const ConsultationsRemoteDataSource(this._client);

  Future<List<ConsultationModel>> getConsultations({
    String? status,
    String? type,
    String? stage,
    String? search,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.consultations,
        queryParameters: {
          if (status != null) 'status': status,
          if (type != null) 'type': type,
          if (stage != null) 'stage': stage,
          if (search != null) 'search': search,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => ConsultationModel.fromJson(e)).toList();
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

  Future<ConsultationModel> getConsultationById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.consultationById(id));
      return ConsultationModel.fromJson(response.data['data'] ?? response.data);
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
