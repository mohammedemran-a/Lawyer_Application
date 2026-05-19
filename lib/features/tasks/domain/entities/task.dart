class Task {
  final int id;
  final int userId;
  final String title;
  final String priority;
  final String status;
  final int percentComplete;
  final String? description;
  final String? dueDate;
  final String? finishedAt;
  final String? notes;
  final List<String> attachments;
  final String? createdAt;

  const Task({
    required this.id,
    required this.userId,
    required this.title,
    this.priority = 'Normal',
    this.status = 'Not Started',
    this.percentComplete = 0,
    this.description,
    this.dueDate,
    this.finishedAt,
    this.notes,
    this.attachments = const [],
    this.createdAt,
  });
}
