import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'database/app_database.dart';
import 'database/daos/habit_dao.dart';
import 'database/daos/task_dao.dart';

part 'injection_container.g.dart';

// Database Provider
@Riverpod(keepAlive: true)
AppDatabase appDatabase(AppDatabaseRef ref) {
  return AppDatabase();
}

// DAO Providers
@Riverpod(keepAlive: true)
HabitDao habitDao(HabitDaoRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return HabitDao(db);
}

@Riverpod(keepAlive: true)
TaskDao taskDao(TaskDaoRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return TaskDao(db);
}
