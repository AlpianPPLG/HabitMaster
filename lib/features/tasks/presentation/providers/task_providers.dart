import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../infra/injection_container.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/i_task_repository.dart';
import '../../domain/usecases/task_usecases.dart';

part 'task_providers.g.dart';

// Repository Provider
@Riverpod(keepAlive: true)
ITaskRepository taskRepository(TaskRepositoryRef ref) {
  final dao = ref.watch(taskDaoProvider);
  return TaskRepositoryImpl(dao);
}

// Use Case Providers
@riverpod
GetTasksUseCase getTasksUseCase(GetTasksUseCaseRef ref) {
  return GetTasksUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
GetTasksDueTodayUseCase getTasksDueTodayUseCase(GetTasksDueTodayUseCaseRef ref) {
  return GetTasksDueTodayUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
CreateTaskUseCase createTaskUseCase(CreateTaskUseCaseRef ref) {
  return CreateTaskUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
UpdateTaskUseCase updateTaskUseCase(UpdateTaskUseCaseRef ref) {
  return UpdateTaskUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
DeleteTaskUseCase deleteTaskUseCase(DeleteTaskUseCaseRef ref) {
  return DeleteTaskUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
CompleteTaskUseCase completeTaskUseCase(CompleteTaskUseCaseRef ref) {
  return CompleteTaskUseCase(ref.watch(taskRepositoryProvider));
}

@riverpod
UncompleteTaskUseCase uncompleteTaskUseCase(UncompleteTaskUseCaseRef ref) {
  return UncompleteTaskUseCase(ref.watch(taskRepositoryProvider));
}
