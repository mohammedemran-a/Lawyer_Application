import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';

class BotRemoteDataSource {
  final ApiClient _client;
  const BotRemoteDataSource(this._client);

  Future<String> sendMessage(String question) async {
    try {
      final response = await _client.dio.post(
        ApiEndpoints.bot,
        data: {'question': question},
      );
      return response.data['response'] as String? ?? 'لا توجد إجابة';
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
