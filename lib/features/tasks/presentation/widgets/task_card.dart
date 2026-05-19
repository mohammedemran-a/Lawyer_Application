import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;

  const TaskCard({super.key, required this.task, this.onTap});

  static const _orange = Color(0xFFD4A24C);

  Color _priorityColor(String priority) => switch (priority) {
    'High' => Colors.red,
    'Low' => Colors.green,
    _ => Colors.orange,
  };

  Color _statusColor(String status) => switch (status) {
    'Completed' => Colors.green,
    'In Progress' => Colors.blue,
    'Deferred' => Colors.red,
    'Waiting' => Colors.purple,
    _ => Colors.grey,
  };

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
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.task_alt_outlined, color: _orange, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  // badge الحالة
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _statusColor(task.status).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _statusColor(task.status),
                        width: 0.8,
                      ),
                    ),
                    child: Text(
                      _statusLabel(task.status),
                      style: TextStyle(
                        fontSize: 11,
                        color: _statusColor(task.status),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  // الأولوية
                  Icon(
                    Icons.flag_outlined,
                    size: 13,
                    color: _priorityColor(task.priority),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _priorityLabel(task.priority),
                    style: TextStyle(
                      fontSize: 12,
                      color: _priorityColor(task.priority),
                    ),
                  ),
                  if (task.dueDate != null) ...[
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 13,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.dueDate!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ],
              ),
              // شريط التقدم
              if (task.percentComplete > 0) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: task.percentComplete / 100,
                          backgroundColor: Colors.grey.shade200,
                          color: _orange,
                          minHeight: 6,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${task.percentComplete}%',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
