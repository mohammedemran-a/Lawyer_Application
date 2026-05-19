import '../repositories/notifications_repository.dart';
import '../entities/notification.dart';

class GetNotificationsUseCase {
  final NotificationsRepository _repository;
  const GetNotificationsUseCase(this._repository);

  Future<List<AppNotification>> call({int page = 1}) => 
      _repository.getNotifications(page: page);
}

class MarkNotificationAsReadUseCase {
  final NotificationsRepository _repository;
  const MarkNotificationAsReadUseCase(this._repository);

  Future<void> call(String id) => _repository.markAsRead(id);
}

class MarkAllNotificationsAsReadUseCase {
  final NotificationsRepository _repository;
  const MarkAllNotificationsAsReadUseCase(this._repository);

  Future<void> call() => _repository.markAllAsRead();
}

class GetUnreadNotificationsCountUseCase {
  final NotificationsRepository _repository;
  const GetUnreadNotificationsCountUseCase(this._repository);

  Future<int> call() => _repository.getUnreadCount();
}
