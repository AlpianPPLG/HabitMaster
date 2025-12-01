import 'dart:ui';
import 'package:drift/drift.dart';
import '../../domain/entities/habit_entity.dart';
import '../../../../infra/database/app_database.dart';
import '../../../../infra/database/converters/type_converters.dart' as converters;

/// Extension to convert from Drift Data Class to Domain Entity
extension HabitDataX on HabitData {
  HabitEntity toEntity() {
    return HabitEntity(
      id: id,
      name: name,
      description: description,
      color: Color(colorValue),
      icon: icon,
      frequency: _parseFrequency(frequency),
      targetDays: _parseTargetDays(targetDays),
      goalCount: goalCount,
      hasReminder: hasReminder,
      reminderTime: reminderTime != null 
          ? const converters.TimeConverter().fromSql(reminderTime!) 
          : null,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isArchived: isArchived,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      totalCompletions: totalCompletions,
    );
  }
  
  HabitFrequency _parseFrequency(String value) {
    return HabitFrequency.values.firstWhere(
      (e) => e.toString().split('.').last == value,
      orElse: () => HabitFrequency.daily,
    );
  }
  
  List<int> _parseTargetDays(String value) {
    return const converters.IntListConverter().fromSql(value);
  }
}

/// Extension to convert from Domain Entity to Drift Companion (for insert/update)
extension HabitEntityX on HabitEntity {
  HabitsCompanion toCompanion() {
    return HabitsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      colorValue: Value(color.value),
      icon: Value(icon),
      frequency: Value(frequency.toString().split('.').last),
      targetDays: Value(const converters.IntListConverter().toSql(targetDays)),
      goalCount: Value(goalCount),
      hasReminder: Value(hasReminder),
      reminderTime: Value(reminderTime != null 
          ? const converters.TimeConverter().toSql(reminderTime!) 
          : null),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isArchived: Value(isArchived),
      currentStreak: Value(currentStreak),
      longestStreak: Value(longestStreak),
      totalCompletions: Value(totalCompletions),
    );
  }
}
