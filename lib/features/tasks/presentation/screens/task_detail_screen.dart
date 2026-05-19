import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/error_widget.dart';
import '../state/tasks_provider.dart';

class TaskDetailScreen extends ConsumerWidget {
  final int taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  static const _orange = Color(0xFFD4A24C);

  String _priorityLabel(String p) => switch (p) {
    'High' => 'عالية',
    'Low' => 'منخفضة',
    _ => 'متوسطة',
  };

  String _statusLabel(String s) => switch (s) {
    'Completed' => 'مكتملة',
    'In Progress' => 'قيد التنفيذ',
    'Deferred' => 'مؤجلة',
    'Waiting' => 'في الانتظار',
    _ => 'لم تبدأ',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskDetailProvider(taskId));

    return Scaffold(
      appBar: AppBar(
        title: taskAsync.maybeWhen(
          data: (t) => Text(t.title),
          orElse: () => const Text('تفاصيل المهمة'),
        ),
        backgroundColor: _orange,
        foregroundColor: Colors.white,
      ),
      body: taskAsync.when(
        loading: () => const LoadingWidget(),
        error:
            (e, _) => AppErrorWidget(
              message: 'تعذر تحميل تفاصيل المهمة',
              onRetry: () => ref.invalidate(taskDetailProvider(taskId)),
            ),
        data:
            (task) => ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // شريط التقدم
                if (task.percentComplete > 0)
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'نسبة الإنجاز',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _orange,
                                ),
                              ),
                              Text(
                                '${task.percentComplete}%',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _orange,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: task.percentComplete / 100,
                              backgroundColor: Colors.grey.shade200,
                              color: _orange,
                              minHeight: 8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                _infoCard('معلومات المهمة', [
                  _row('العنوان', task.title),
                  _row('الأولوية', _priorityLabel(task.priority)),
                  _row('الحالة', _statusLabel(task.status)),
                  if (task.dueDate != null)
                    _row('تاريخ الاستحقاق', task.dueDate!),
                  if (task.finishedAt != null)
                    _row('تاريخ الإكمال', task.finishedAt!),
                  if (task.createdAt != null)
                    _row('تاريخ الإنشاء', task.createdAt!),
                ]),

                if (task.description != null)
                  _infoCard('الوصف', [
                    Text(
                      task.description!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ]),

                if (task.notes != null)
                  _infoCard('ملاحظات', [
                    Text(task.notes!, style: const TextStyle(fontSize: 14)),
                  ]),

                if (task.attachments.isNotEmpty)
                  _infoCard(
                    'المرفقات (${task.attachments.length})',
                    task.attachments.map((url) => _fileRow(url)).toList(),
                  ),
              ],
            ),
      ),
    );
  }

  Widget _infoCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: _orange,
              ),
            ),
            const Divider(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fileRow(String url) {
    final fileName = url.split('/').last;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.attach_file, size: 16, color: _orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              fileName,
              style: const TextStyle(fontSize: 13, color: Colors.blue),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
