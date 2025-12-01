import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/task_entity.dart';

abstract class ITaskRepository {
  /// Get all active tasks
  Stream<Either<Failure, List<TaskEntity>>> watchActiveTasks();
  
  /// Get completed tasks
  Stream<Either<Failure, List<TaskEntity>>> watchCompletedTasks();
  
  /// Get tasks due today
  Stream<Either<Failure, List<TaskEntity>>> watchTasksDueToday();
  
  /// Get overdue tasks
  Stream<Either<Failure, List<TaskEntity>>> watchOverdueTasks();
  
  /// Get single task
  Stream<Either<Failure, TaskEntity>> watchTask(String id);
  
  /// Get single task (future)
  Future<Either<Failure, TaskEntity>> getTask(String id);
  
  /// Create task
  Future<Either<Failure, Unit>> createTask(TaskEntity task);
  
  /// Update task
  Future<Either<Failure, Unit>> updateTask(TaskEntity task);
  
  /// Delete task
  Future<Either<Failure, Unit>> deleteTask(String id);
  
  /// Archive task
  Future<Either<Failure, Unit>> archiveTask(String id);
  
  /// Complete task
  Future<Either<Failure, Unit>> completeTask(String id);
  
  /// Uncomplete task
  Future<Either<Failure, Unit>> uncompleteTask(String id);
  
  /// Get task statistics
  Future<Either<Failure, Map<String, dynamic>>> getTaskStatistics();
}
