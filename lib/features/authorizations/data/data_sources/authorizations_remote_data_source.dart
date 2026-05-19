import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/authorization_model.dart';

class AuthorizationsRemoteDataSource {
  final ApiClient _client;
  const AuthorizationsRemoteDataSource(this._client);

  Future<List<AuthorizationModel>> getAuthorizations({
    String? type,
    String? search,
    int page = 1,
  }) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.authorizations,
        queryParameters: {
          if (type != null) 'type': type,
          if (search != null) 'search': search,
          'page': page,
          'per_page': 15,
        },
      );
      final List data = response.data['data'] ?? [];
      return data.map((e) => AuthorizationModel.fromJson(e)).toList();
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

  Future<AuthorizationModel> getAuthorizationById(int id) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.authorizationById(id),
      );
      return AuthorizationModel.fromJson(
        response.data['data'] ?? response.data,
      );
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
