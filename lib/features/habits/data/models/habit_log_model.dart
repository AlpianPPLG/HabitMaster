import 'package:drift/drift.dart';
import '../../domain/entities/habit_log_entity.dart';
import '../../../../infra/database/app_database.dart';

extension HabitLogDataX on HabitLogData {
  HabitLogEntity toEntity() {
    return HabitLogEntity(
      id: id,
      habitId: habitId,
      completedAt: completedAt,
      completionDate: completionDate,
      note: note,
      createdAt: createdAt,
    );
  }
}
