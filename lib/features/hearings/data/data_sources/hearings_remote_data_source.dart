import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/hearing_model.dart';

class HearingsRemoteDataSource {
  final ApiClient _client;
  const HearingsRemoteDataSource(this._client);

  Future<List<HearingModel>> getHearings({
    int? caseId,
    String? from,
    String? until,
    bool upcomingOnly = false,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.hearings,
        queryParameters: {
          if (caseId != null) 'case_id': caseId,
          if (from != null) 'from': from,
          if (until != null) 'until': until,
          if (upcomingOnly) 'upcoming': 1,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => HearingModel.fromJson(e)).toList();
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

  Future<HearingModel> getHearingById(int id) async {
    try {
      final response = await _client.dio.get(ApiEndpoints.hearingById(id));
      return HearingModel.fromJson(response.data['data'] ?? response.data);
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
