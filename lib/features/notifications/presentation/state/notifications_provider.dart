import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/notifications_remote_data_source.dart';
import '../../data/repositories/notifications_repository_impl.dart';
import '../../domain/entities/notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../../domain/usecases/notification_usecases.dart';

// ─── Providers ───────────────────────────────────────────────────────────────

final notificationsRemoteDataSourceProvider = Provider<NotificationsRemoteDataSource>((ref) {
  return NotificationsRemoteDataSource(ref.watch(apiClientProvider));
});

final notificationsRepositoryProvider = Provider<NotificationsRepository>((ref) {
  return NotificationsRepositoryImpl(ref.watch(notificationsRemoteDataSourceProvider));
});

final getNotificationsUseCaseProvider = Provider<GetNotificationsUseCase>((ref) {
  return GetNotificationsUseCase(ref.watch(notificationsRepositoryProvider));
});

final markReadUseCaseProvider = Provider<MarkNotificationAsReadUseCase>((ref) {
  return MarkNotificationAsReadUseCase(ref.watch(notificationsRepositoryProvider));
});

final markAllReadUseCaseProvider = Provider<MarkAllNotificationsAsReadUseCase>((ref) {
  return MarkAllNotificationsAsReadUseCase(ref.watch(notificationsRepositoryProvider));
});

final unreadCountUseCaseProvider = Provider<GetUnreadNotificationsCountUseCase>((ref) {
  return GetUnreadNotificationsCountUseCase(ref.watch(notificationsRepositoryProvider));
});

// ─── State ───────────────────────────────────────────────────────────────────

class NotificationsState {
  final List<AppNotification> items;
  final bool isLoading;
  final String? error;
  final int unreadCount;

  const NotificationsState({
    this.items = const [],
    this.isLoading = false,
    this.error,
    this.unreadCount = 0,
  });

  NotificationsState copyWith({
    List<AppNotification>? items,
    bool? isLoading,
    String? error,
    int? unreadCount,
  }) {
    return NotificationsState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}

// ─── Notifier ────────────────────────────────────────────────────────────────

class NotificationsNotifier extends StateNotifier<NotificationsState> {
  final GetNotificationsUseCase _getNotifications;
  final MarkNotificationAsReadUseCase _markRead;
  final MarkAllNotificationsAsReadUseCase _markAllRead;
  final GetUnreadNotificationsCountUseCase _getUnreadCount;

  NotificationsNotifier({
    required GetNotificationsUseCase getNotifications,
    required MarkNotificationAsReadUseCase markRead,
    required MarkAllNotificationsAsReadUseCase markAllRead,
    required GetUnreadNotificationsCountUseCase getUnreadCount,
  })  : _getNotifications = getNotifications,
        _markRead = markRead,
        _markAllRead = markAllRead,
        _getUnreadCount = getUnreadCount,
        super(const NotificationsState());

  Future<void> loadNotifications() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await _getNotifications();
      final count = await _getUnreadCount();
      state = state.copyWith(items: items, unreadCount: count, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _markRead(id);
      final updatedItems = state.items.map((item) {
        if (item.id == id) {
          return AppNotification(
            id: item.id,
            title: item.title,
            body: item.body,
            data: item.data,
            createdAt: item.createdAt,
            readAt: DateTime.now(),
          );
        }
        return item;
      }).toList();
      
      state = state.copyWith(
        items: updatedItems,
        unreadCount: (state.unreadCount - 1).clamp(0, 999),
      );
    } catch (_) {}
  }

  Future<void> markAllAsRead() async {
    try {
      await _markAllRead();
      final updatedItems = state.items.map((item) {
        return AppNotification(
          id: item.id,
          title: item.title,
          body: item.body,
          data: item.data,
          createdAt: item.createdAt,
          readAt: DateTime.now(),
        );
      }).toList();
      state = state.copyWith(items: updatedItems, unreadCount: 0);
    } catch (_) {}
  }
}

final notificationsProvider = StateNotifierProvider<NotificationsNotifier, NotificationsState>((ref) {
  return NotificationsNotifier(
    getNotifications: ref.watch(getNotificationsUseCaseProvider),
    markRead: ref.watch(markReadUseCaseProvider),
    markAllRead: ref.watch(markAllReadUseCaseProvider),
    getUnreadCount: ref.watch(unreadCountUseCaseProvider),
  );
});
