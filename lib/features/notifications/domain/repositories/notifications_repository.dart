import '../../domain/entities/notification.dart';

abstract class NotificationsRepository {
  Future<List<AppNotification>> getNotifications({int page = 1});
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
  Future<int> getUnreadCount();
}
