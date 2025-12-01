import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../infra/database/daos/task_dao.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/i_task_repository.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements ITaskRepository {
  final TaskDao _taskDao;
  
  TaskRepositoryImpl(this._taskDao);
  
  @override
  Stream<Either<Failure, List<TaskEntity>>> watchActiveTasks() {
    return _taskDao.watchActiveTasks().map((tasks) {
      try {
        return Right(tasks.map((t) => t.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Stream<Either<Failure, List<TaskEntity>>> watchCompletedTasks() {
    return _taskDao.watchCompletedTasks().map((tasks) {
      try {
        return Right(tasks.map((t) => t.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Stream<Either<Failure, List<TaskEntity>>> watchTasksDueToday() {
    return _taskDao.watchTasksDueToday().map((tasks) {
      try {
        return Right(tasks.map((t) => t.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Stream<Either<Failure, List<TaskEntity>>> watchOverdueTasks() {
    return _taskDao.watchOverdueTasks().map((tasks) {
      try {
        return Right(tasks.map((t) => t.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Stream<Either<Failure, TaskEntity>> watchTask(String id) {
    return _taskDao.watchTask(id).map((task) {
      if (task == null) {
        return Left(Failure.notFound(message: 'Task not found', entityId: id));
      }
      try {
        return Right(task.toEntity());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Future<Either<Failure, TaskEntity>> getTask(String id) async {
    try {
      final task = await _taskDao.getTask(id);
      if (task == null) {
        return Left(Failure.notFound(message: 'Task not found', entityId: id));
      }
      return Right(task.toEntity());
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> createTask(TaskEntity task) async {
    try {
      await _taskDao.createTask(task.toCompanion());
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> updateTask(TaskEntity task) async {
    try {
      final result = await _taskDao.updateTask(task.toCompanion());
      if (!result) {
        return Left(Failure.notFound(message: 'Task not found', entityId: task.id));
      }
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> deleteTask(String id) async {
    try {
      await _taskDao.deleteTask(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> archiveTask(String id) async {
    try {
      await _taskDao.archiveTask(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> completeTask(String id) async {
    try {
      await _taskDao.completeTask(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> uncompleteTask(String id) async {
    try {
      await _taskDao.uncompleteTask(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Map<String, dynamic>>> getTaskStatistics() async {
    try {
      final stats = await _taskDao.getTaskStatistics();
      return Right({
        'total': stats.total,
        'completed': stats.completed,
        'active': stats.active,
        'overdue': stats.overdue,
        'highPriority': stats.highPriority,
        'completionRate': stats.completionRate,
      });
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
}
