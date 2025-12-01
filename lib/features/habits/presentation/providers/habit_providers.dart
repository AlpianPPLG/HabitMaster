import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../infra/injection_container.dart';
import '../../data/repositories/habit_repository_impl.dart';
import '../../domain/repositories/i_habit_repository.dart';
import '../../domain/usecases/habit_usecases.dart';
import '../../domain/usecases/habit_completion_usecases.dart';

part 'habit_providers.g.dart';

// Repository Provider
@Riverpod(keepAlive: true)
IHabitRepository habitRepository(HabitRepositoryRef ref) {
  final dao = ref.watch(habitDaoProvider);
  return HabitRepositoryImpl(dao);
}

// Use Case Providers
@riverpod
GetHabitsUseCase getHabitsUseCase(GetHabitsUseCaseRef ref) {
  return GetHabitsUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
GetHabitUseCase getHabitUseCase(GetHabitUseCaseRef ref) {
  return GetHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
CreateHabitUseCase createHabitUseCase(CreateHabitUseCaseRef ref) {
  return CreateHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
UpdateHabitUseCase updateHabitUseCase(UpdateHabitUseCaseRef ref) {
  return UpdateHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
DeleteHabitUseCase deleteHabitUseCase(DeleteHabitUseCaseRef ref) {
  return DeleteHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
ArchiveHabitUseCase archiveHabitUseCase(ArchiveHabitUseCaseRef ref) {
  return ArchiveHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
CompleteHabitUseCase completeHabitUseCase(CompleteHabitUseCaseRef ref) {
  return CompleteHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
UncompleteHabitUseCase uncompleteHabitUseCase(UncompleteHabitUseCaseRef ref) {
  return UncompleteHabitUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
CheckHabitCompletionUseCase checkHabitCompletionUseCase(CheckHabitCompletionUseCaseRef ref) {
  return CheckHabitCompletionUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
GetHabitLogsUseCase getHabitLogsUseCase(GetHabitLogsUseCaseRef ref) {
  return GetHabitLogsUseCase(ref.watch(habitRepositoryProvider));
}

@riverpod
GetStreakStatisticsUseCase getStreakStatisticsUseCase(GetStreakStatisticsUseCaseRef ref) {
  return GetStreakStatisticsUseCase(ref.watch(habitRepositoryProvider));
}
