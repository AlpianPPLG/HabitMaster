import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/util/streak_helper.dart';
import '../../../../infra/database/daos/habit_dao.dart';
import '../../../../infra/database/converters/type_converters.dart' as converters;
import '../../domain/entities/habit_entity.dart';
import '../../domain/entities/habit_log_entity.dart';
import '../../domain/entities/streak_entity.dart';
import '../../domain/repositories/i_habit_repository.dart';
import '../models/habit_model.dart';
import '../models/habit_log_model.dart';

class HabitRepositoryImpl implements IHabitRepository {
  final HabitDao _habitDao;
  
  HabitRepositoryImpl(this._habitDao);
  
  @override
  Stream<Either<Failure, List<HabitEntity>>> watchHabits() {
    return _habitDao.watchAllHabits().map((habits) {
      try {
        return Right(habits.map((h) => h.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Stream<Either<Failure, HabitEntity>> watchHabit(String id) {
    return _habitDao.watchHabit(id).map((habit) {
      if (habit == null) {
        return Left(Failure.notFound(message: 'Habit not found', entityId: id));
      }
      try {
        return Right(habit.toEntity());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Future<Either<Failure, HabitEntity>> getHabit(String id) async {
    try {
      final habit = await _habitDao.getHabit(id);
      if (habit == null) {
        return Left(Failure.notFound(message: 'Habit not found', entityId: id));
      }
      return Right(habit.toEntity());
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> createHabit(HabitEntity habit) async {
    try {
      await _habitDao.createHabit(habit.toCompanion());
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> updateHabit(HabitEntity habit) async {
    try {
      final result = await _habitDao.updateHabit(habit.toCompanion());
      if (!result) {
        return Left(Failure.notFound(message: 'Habit not found', entityId: habit.id));
      }
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> deleteHabit(String id) async {
    try {
      await _habitDao.deleteHabit(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> archiveHabit(String id) async {
    try {
      await _habitDao.archiveHabit(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> unarchiveHabit(String id) async {
    try {
      await _habitDao.unarchiveHabit(id);
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Stream<Either<Failure, List<HabitLogEntity>>> watchHabitLogs(String habitId) {
    return _habitDao.watchHabitLogs(habitId).map((logs) {
      try {
        return Right(logs.map((l) => l.toEntity()).toList());
      } catch (e, s) {
        return Left(Failure.unexpected(message: e.toString(), stackTrace: s));
      }
    });
  }
  
  @override
  Future<Either<Failure, List<HabitLogEntity>>> getHabitLogsInRange({
    required String habitId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final logs = await _habitDao.getHabitLogsInRange(
        habitId: habitId,
        startDate: startDate,
        endDate: endDate,
      );
      return Right(logs.map((l) => l.toEntity()).toList());
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, bool>> isHabitCompletedOnDate({
    required String habitId,
    required DateTime date,
  }) async {
    try {
      final result = await _habitDao.isHabitCompletedOnDate(
        habitId: habitId,
        date: date,
      );
      return Right(result);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> completeHabit({
    required String habitId,
    required DateTime date,
    String? note,
  }) async {
    try {
      await _habitDao.completeHabit(
        habitId: habitId,
        date: date,
        note: note,
      );
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> uncompleteHabit({
    required String habitId,
    required DateTime date,
  }) async {
    try {
      await _habitDao.uncompleteHabit(
        habitId: habitId,
        date: date,
      );
      return const Right(unit);
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
  
  @override
  Future<Either<Failure, StreakEntity>> getStreakStatistics({
    required String habitId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final habit = await _habitDao.getHabit(habitId);
      if (habit == null) {
        return Left(Failure.notFound(message: 'Habit not found', entityId: habitId));
      }
      
      final logs = await _habitDao.watchHabitLogs(habitId).first;
      final completionDates = logs.map((l) => l.completionDate).toList();
      
      final currentStreak = StreakHelper.calculateCurrentStreak(completionDates);
      final longestStreak = StreakHelper.calculateLongestStreak(completionDates);
      
      final start = startDate ?? DateTime(DateTime.now().year, DateTime.now().month, 1);
      final end = endDate ?? DateTime.now();
      
      final targetDays = const converters.IntListConverter().fromSql(habit.targetDays);
      
      final completionRate = StreakHelper.calculateCompletionRate(
        completionDates: completionDates,
        startDate: start,
        endDate: end,
        targetDays: targetDays,
      );
      
      final missingDays = StreakHelper.getMissingDaysInMonth(
        completionDates: completionDates,
        targetDays: targetDays,
        month: start,
      );
      
      return Right(StreakEntity(
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        totalCompletions: logs.length,
        completionRate: completionRate,
        completionDates: completionDates,
        missingDates: missingDays,
      ));
    } catch (e, s) {
      return Left(Failure.database(message: e.toString(), stackTrace: s));
    }
  }
}
