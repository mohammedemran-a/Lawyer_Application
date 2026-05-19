import '../entities/task.dart';

abstract class TasksRepository {
  Future<List<Task>> getTasks({String? status, String? search});
  Future<Task> getTaskById(int id);
  Future<Task> updateTaskStatus(int id, String status);
}
