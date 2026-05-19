import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../state/notifications_provider.dart';
import '../../domain/entities/notification.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(notificationsProvider.notifier).loadNotifications(),
    );
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFD4A24C);
    final state = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإشعارات'),
        backgroundColor: orange,
        foregroundColor: Colors.white,
        actions: [
          if (state.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.done_all),
              tooltip: 'تحديد الكل كمقروء',
              onPressed:
                  () =>
                      ref.read(notificationsProvider.notifier).markAllAsRead(),
            ),
        ],
      ),
      body:
          state.isLoading && state.items.isEmpty
              ? const Center(child: CircularProgressIndicator(color: orange))
              : RefreshIndicator(
                onRefresh:
                    () =>
                        ref
                            .read(notificationsProvider.notifier)
                            .loadNotifications(),
                color: orange,
                child:
                    state.items.isEmpty
                        ? const Center(child: Text('لا توجد إشعارات حالياً'))
                        : ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: state.items.length,
                          separatorBuilder:
                              (context, index) => const Divider(height: 24),
                          itemBuilder: (context, index) {
                            final item = state.items[index];
                            return _NotificationTile(
                              notification: item,
                              orange: orange,
                              onTap: () {
                                if (!item.isRead) {
                                  ref
                                      .read(notificationsProvider.notifier)
                                      .markAsRead(item.id);
                                }
                                // هنا يمكن إضافة منطق للانتقال لصفحة تفاصيل القضية/الجلسة بناءً على item.data['type']
                              },
                            );
                          },
                        ),
              ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final Color orange;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.notification,
    required this.orange,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForType(notification.data['type']);
    final timeStr = _formatTime(notification.createdAt);

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: orange.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: orange, size: 24),
                ),
                if (!notification.isRead)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        notification.title,
                        style: TextStyle(
                          fontWeight:
                              notification.isRead
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        timeStr,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.body,
                    style: TextStyle(
                      color:
                          notification.isRead
                              ? Colors.grey.shade600
                              : Colors.grey.shade800,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(String? type) {
    switch (type) {
      case 'hearing':
        return Icons.calendar_today_outlined;
      case 'case':
        return Icons.description_outlined;
      case 'consultation':
        return Icons.chat_outlined;
      case 'task':
        return Icons.check_circle_outline;
      default:
        return Icons.notifications_none_outlined;
    }
  }

  String _formatTime(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) {
      return 'منذ ${diff.inMinutes} دقيقة';
    } else if (diff.inHours < 24) {
      return 'منذ ${diff.inHours} ساعة';
    } else {
      return DateFormat('yyyy/MM/dd').format(date);
    }
  }
}
