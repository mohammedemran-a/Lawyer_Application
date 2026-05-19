import '../../domain/entities/task.dart';

class TaskModel extends Task {
  const TaskModel({
    required super.id,
    required super.userId,
    required super.title,
    super.priority,
    super.status,
    super.percentComplete,
    super.description,
    super.dueDate,
    super.finishedAt,
    super.notes,
    super.attachments,
    super.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    // المرفقات قد تكون null أو list
    List<String> attachments = [];
    if (json['attachments'] != null) {
      attachments = List<String>.from(json['attachments']);
    }

    return TaskModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      title: json['title'] as String,
      priority: json['priority'] as String? ?? 'Normal',
      status: json['status'] as String? ?? 'Not Started',
      percentComplete: json['percent_complete'] as int? ?? 0,
      description: json['description'] as String?,
      dueDate: json['due_date'] as String?,
      finishedAt: json['finished_at'] as String?,
      notes: json['notes'] as String?,
      attachments: attachments,
      createdAt: json['created_at'] as String?,
    );
  }
}
