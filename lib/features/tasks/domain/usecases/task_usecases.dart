import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/task_entity.dart';
import '../repositories/i_task_repository.dart';

class GetTasksUseCase {
  final ITaskRepository repository;
  
  GetTasksUseCase(this.repository);
  
  Stream<Either<Failure, List<TaskEntity>>> call({bool completed = false}) {
    if (completed) {
      return repository.watchCompletedTasks();
    }
    return repository.watchActiveTasks();
  }
}

class GetTasksDueTodayUseCase {
  final ITaskRepository repository;
  
  GetTasksDueTodayUseCase(this.repository);
  
  Stream<Either<Failure, List<TaskEntity>>> call() {
    return repository.watchTasksDueToday();
  }
}

class CreateTaskUseCase {
  final ITaskRepository repository;
  
  CreateTaskUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(TaskEntity task) {
    if (task.name.trim().isEmpty) {
      return Future.value(const Left(Failure.validation(
        message: 'Task name cannot be empty',
      )));
    }
    return repository.createTask(task);
  }
}

class UpdateTaskUseCase {
  final ITaskRepository repository;
  
  UpdateTaskUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(TaskEntity task) {
    if (task.name.trim().isEmpty) {
      return Future.value(const Left(Failure.validation(
        message: 'Task name cannot be empty',
      )));
    }
    return repository.updateTask(task);
  }
}

class DeleteTaskUseCase {
  final ITaskRepository repository;
  
  DeleteTaskUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(String id) {
    return repository.deleteTask(id);
  }
}

class CompleteTaskUseCase {
  final ITaskRepository repository;
  
  CompleteTaskUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(String id) {
    return repository.completeTask(id);
  }
}

class UncompleteTaskUseCase {
  final ITaskRepository repository;
  
  UncompleteTaskUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(String id) {
    return repository.uncompleteTask(id);
  }
}
