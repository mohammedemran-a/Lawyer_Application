import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../data_sources/notifications_remote_data_source.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource _dataSource;
  const NotificationsRepositoryImpl(this._dataSource);

  @override
  Future<List<AppNotification>> getNotifications({int page = 1}) async {
    try {
      return await _dataSource.getNotifications(page: page);
    } on UnauthorizedException {
      throw const UnauthorizedFailure();
    } on ServerException catch (e) {
      throw ServerFailure(message: e.message, statusCode: e.statusCode);
    } on NetworkException {
      throw const NetworkFailure();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dataSource.markAsRead(id);
    } catch (_) {
      throw const NetworkFailure();
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await _dataSource.markAllAsRead();
    } catch (_) {
      throw const NetworkFailure();
    }
  }

  @override
  Future<int> getUnreadCount() async {
    try {
      return await _dataSource.getUnreadCount();
    } catch (_) {
      return 0;
    }
  }
}
