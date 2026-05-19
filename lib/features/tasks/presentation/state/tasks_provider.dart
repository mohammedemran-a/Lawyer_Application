import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/data_sources/tasks_remote_data_source.dart';
import '../../data/repositories/tasks_repository_impl.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../../domain/usecases/get_tasks.dart';

// ─── Providers للطبقات ───────────────────────────────────────────────────────

final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>((ref) {
  return TasksRemoteDataSource(ref.watch(apiClientProvider));
});

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepositoryImpl(ref.watch(tasksRemoteDataSourceProvider));
});

final getTasksUseCaseProvider = Provider<GetTasksUseCase>((ref) {
  return GetTasksUseCase(ref.watch(tasksRepositoryProvider));
});

final getTaskByIdUseCaseProvider = Provider<GetTaskByIdUseCase>((ref) {
  return GetTaskByIdUseCase(ref.watch(tasksRepositoryProvider));
});

final updateTaskStatusUseCaseProvider = Provider<UpdateTaskStatusUseCase>((
  ref,
) {
  return UpdateTaskStatusUseCase(ref.watch(tasksRepositoryProvider));
});

// ─── Filter State ─────────────────────────────────────────────────────────────

class TasksFilter {
  final String? status;
  final String? search;

  const TasksFilter({this.status, this.search});

  TasksFilter copyWith({String? status, String? search}) {
    return TasksFilter(
      status: status ?? this.status,
      search: search ?? this.search,
    );
  }
}

final tasksFilterProvider = StateProvider<TasksFilter>(
  (ref) => const TasksFilter(),
);

// ─── List Provider ────────────────────────────────────────────────────────────

final tasksProvider = FutureProvider.autoDispose<List<Task>>((ref) {
  final filter = ref.watch(tasksFilterProvider);
  final useCase = ref.watch(getTasksUseCaseProvider);
  return useCase(status: filter.status, search: filter.search);
});

// ─── Detail Provider ──────────────────────────────────────────────────────────

final taskDetailProvider = FutureProvider.autoDispose.family<Task, int>((
  ref,
  id,
) {
  return ref.watch(getTaskByIdUseCaseProvider).call(id);
});
