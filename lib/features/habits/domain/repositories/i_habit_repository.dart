import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/habit_entity.dart';
import '../entities/habit_log_entity.dart';
import '../entities/streak_entity.dart';

/// Repository interface for Habit operations
/// This is the contract that data layer must implement
abstract class IHabitRepository {
  /// Get all active habits
  Stream<Either<Failure, List<HabitEntity>>> watchHabits();
  
  /// Get a single habit by ID
  Stream<Either<Failure, HabitEntity>> watchHabit(String id);
  
  /// Get habit by ID (one-time fetch)
  Future<Either<Failure, HabitEntity>> getHabit(String id);
  
  /// Create a new habit
  Future<Either<Failure, Unit>> createHabit(HabitEntity habit);
  
  /// Update an existing habit
  Future<Either<Failure, Unit>> updateHabit(HabitEntity habit);
  
  /// Delete a habit
  Future<Either<Failure, Unit>> deleteHabit(String id);
  
  /// Archive a habit (soft delete)
  Future<Either<Failure, Unit>> archiveHabit(String id);
  
  /// Unarchive a habit
  Future<Either<Failure, Unit>> unarchiveHabit(String id);
  
  /// Get habit completion logs
  Stream<Either<Failure, List<HabitLogEntity>>> watchHabitLogs(String habitId);
  
  /// Get logs in a date range
  Future<Either<Failure, List<HabitLogEntity>>> getHabitLogsInRange({
    required String habitId,
    required DateTime startDate,
    required DateTime endDate,
  });
  
  /// Check if habit is completed on a specific date
  Future<Either<Failure, bool>> isHabitCompletedOnDate({
    required String habitId,
    required DateTime date,
  });
  
  /// Mark habit as complete
  Future<Either<Failure, Unit>> completeHabit({
    required String habitId,
    required DateTime date,
    String? note,
  });
  
  /// Uncomplete a habit
  Future<Either<Failure, Unit>> uncompleteHabit({
    required String habitId,
    required DateTime date,
  });
  
  /// Get streak statistics for a habit
  Future<Either<Failure, StreakEntity>> getStreakStatistics({
    required String habitId,
    DateTime? startDate,
    DateTime? endDate,
  });
}
