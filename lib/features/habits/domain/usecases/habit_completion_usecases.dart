import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/habit_log_entity.dart';
import '../entities/streak_entity.dart';
import '../repositories/i_habit_repository.dart';

/// Use case for completing a habit
class CompleteHabitUseCase {
  final IHabitRepository repository;
  
  CompleteHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call({
    required String habitId,
    required DateTime date,
    String? note,
  }) {
    return repository.completeHabit(
      habitId: habitId,
      date: date,
      note: note,
    );
  }
}

/// Use case for uncompleting a habit (undo)
class UncompleteHabitUseCase {
  final IHabitRepository repository;
  
  UncompleteHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call({
    required String habitId,
    required DateTime date,
  }) {
    return repository.uncompleteHabit(
      habitId: habitId,
      date: date,
    );
  }
}

/// Use case for checking if habit is completed on a date
class CheckHabitCompletionUseCase {
  final IHabitRepository repository;
  
  CheckHabitCompletionUseCase(this.repository);
  
  Future<Either<Failure, bool>> call({
    required String habitId,
    required DateTime date,
  }) {
    return repository.isHabitCompletedOnDate(
      habitId: habitId,
      date: date,
    );
  }
}

/// Use case for getting habit logs
class GetHabitLogsUseCase {
  final IHabitRepository repository;
  
  GetHabitLogsUseCase(this.repository);
  
  Stream<Either<Failure, List<HabitLogEntity>>> call(String habitId) {
    return repository.watchHabitLogs(habitId);
  }
}

/// Use case for getting streak statistics
class GetStreakStatisticsUseCase {
  final IHabitRepository repository;
  
  GetStreakStatisticsUseCase(this.repository);
  
  Future<Either<Failure, StreakEntity>> call({
    required String habitId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return repository.getStreakStatistics(
      habitId: habitId,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
