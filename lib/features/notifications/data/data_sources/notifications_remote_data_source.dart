import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/error/exceptions.dart';
import '../models/notification_model.dart';

class NotificationsRemoteDataSource {
  final ApiClient _client;
  const NotificationsRemoteDataSource(this._client);

  Future<List<NotificationModel>> getNotifications({int page = 1}) async {
    try {
      final response = await _client.dio.get(
        ApiEndpoints.notifications,
        queryParameters: {'page': page},
      );
      
      final List data = response.data['data']['data'] ?? [];
      return data.map((json) => NotificationModel.fromJson(json)).toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) throw const UnauthorizedException();
      throw ServerException(
        message: e.response?.data?['message'] ?? 'حدث خطأ غير متوقع',
        statusCode: e.response?.statusCode,
      );
    } catch (_) {
      throw const NetworkException();
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _client.dio.post(ApiEndpoints.markNotificationRead(id));
    } catch (_) {
      throw const NetworkException();
    }
  }

  Future<void> markAllAsRead() async {
    try {
      await _client.dio.post('${ApiEndpoints.notifications}/read-all');
    } catch (_) {
      throw const NetworkException();
    }
  }

  Future<int> getUnreadCount() async {
    try {
      final response = await _client.dio.get('${ApiEndpoints.notifications}/unread-count');
      return response.data['unread_count'] as int? ?? 0;
    } catch (_) {
      return 0;
    }
  }
}
