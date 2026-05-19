import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../domain/entities/notification.dart';
import '../../domain/repositories/notification_repository.dart';
import '../models/notification_model.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final ApiClient _client;
  NotificationRepositoryImpl(this._client);

  @override
  Future<List<AppNotification>> getNotifications({int page = 1}) async {
    final response = await _client.dio.get(
      ApiEndpoints.notifications,
      queryParameters: {'page': page},
    );
    final List<dynamic> data = response.data['data'];
    return data.map((json) => NotificationModel.fromJson(json)).toList();
  }

  @override
  Future<int> getUnreadCount() async {
    final response = await _client.dio.get('${ApiEndpoints.notifications}/unread-count');
    return response.data['unread_count'] as int;
  }

  @override
  Future<void> markAsRead(String id) async {
    await _client.dio.post('${ApiEndpoints.notifications}/$id/read');
  }

  @override
  Future<void> markAllAsRead() async {
    await _client.dio.post('${ApiEndpoints.notifications}/read-all');
  }

  @override
  Future<void> deleteNotification(String id) async {
    await _client.dio.delete('${ApiEndpoints.notifications}/$id');
  }
}
