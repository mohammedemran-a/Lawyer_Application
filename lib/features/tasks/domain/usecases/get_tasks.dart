import '../entities/task.dart';
import '../repositories/tasks_repository.dart';

class GetTasksUseCase {
  final TasksRepository _repository;
  const GetTasksUseCase(this._repository);

  Future<List<Task>> call({String? status, String? search}) {
    return _repository.getTasks(status: status, search: search);
  }
}

class GetTaskByIdUseCase {
  final TasksRepository _repository;
  const GetTaskByIdUseCase(this._repository);

  Future<Task> call(int id) => _repository.getTaskById(id);
}

class UpdateTaskStatusUseCase {
  final TasksRepository _repository;
  const UpdateTaskStatusUseCase(this._repository);

  Future<Task> call(int id, String status) =>
      _repository.updateTaskStatus(id, status);
}
