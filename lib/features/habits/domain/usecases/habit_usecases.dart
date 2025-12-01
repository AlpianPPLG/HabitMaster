import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/habit_entity.dart';
import '../repositories/i_habit_repository.dart';

/// Use case for getting all habits
class GetHabitsUseCase {
  final IHabitRepository repository;
  
  GetHabitsUseCase(this.repository);
  
  Stream<Either<Failure, List<HabitEntity>>> call() {
    return repository.watchHabits();
  }
}

/// Use case for getting a single habit
class GetHabitUseCase {
  final IHabitRepository repository;
  
  GetHabitUseCase(this.repository);
  
  Stream<Either<Failure, HabitEntity>> call(String id) {
    return repository.watchHabit(id);
  }
}

/// Use case for creating a habit
class CreateHabitUseCase {
  final IHabitRepository repository;
  
  CreateHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(HabitEntity habit) async {
    // Business logic validation
    if (habit.name.trim().isEmpty) {
      return Left(const Failure.validation(
        message: 'Habit name cannot be empty',
      ));
    }
    
    if (habit.targetDays.isEmpty) {
      return Left(const Failure.validation(
        message: 'Please select at least one day',
      ));
    }
    
    if (habit.goalCount <= 0) {
      return Left(const Failure.validation(
        message: 'Goal must be greater than 0',
      ));
    }
    
    return repository.createHabit(habit);
  }
}

/// Use case for updating a habit
class UpdateHabitUseCase {
  final IHabitRepository repository;
  
  UpdateHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(HabitEntity habit) async {
    // Business logic validation
    if (habit.name.trim().isEmpty) {
      return Left(const Failure.validation(
        message: 'Habit name cannot be empty',
      ));
    }
    
    if (habit.targetDays.isEmpty) {
      return Left(const Failure.validation(
        message: 'Please select at least one day',
      ));
    }
    
    if (habit.goalCount <= 0) {
      return Left(const Failure.validation(
        message: 'Goal must be greater than 0',
      ));
    }
    
    return repository.updateHabit(habit);
  }
}

/// Use case for deleting a habit
class DeleteHabitUseCase {
  final IHabitRepository repository;
  
  DeleteHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(String id) {
    return repository.deleteHabit(id);
  }
}

/// Use case for archiving a habit
class ArchiveHabitUseCase {
  final IHabitRepository repository;
  
  ArchiveHabitUseCase(this.repository);
  
  Future<Either<Failure, Unit>> call(String id) {
    return repository.archiveHabit(id);
  }
}
