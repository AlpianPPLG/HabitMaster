import 'dart:ui';
import 'package:drift/drift.dart';
import '../../domain/entities/task_entity.dart';
import '../../../../infra/database/app_database.dart';
import '../../../../infra/database/converters/type_converters.dart' as converters;

extension TaskDataX on TaskData {
  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      name: name,
      description: description,
      priority: _parsePriority(priority),
      dueDate: dueDate,
      isCompleted: isCompleted,
      completedAt: completedAt,
      color: Color(colorValue),
      isRecurring: isRecurring,
      recurrencePattern: recurrencePattern,
      recurrenceDays: recurrenceDays != null 
          ? const converters.IntListConverter().fromSql(recurrenceDays!) 
          : null,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isArchived: isArchived,
    );
  }
  
  TaskPriority _parsePriority(String value) {
    return TaskPriority.values.firstWhere(
      (e) => e.toString().split('.').last == value,
      orElse: () => TaskPriority.medium,
    );
  }
}

extension TaskEntityX on TaskEntity {
  TasksCompanion toCompanion() {
    return TasksCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      priority: Value(priority.toString().split('.').last),
      dueDate: Value(dueDate),
      isCompleted: Value(isCompleted),
      completedAt: Value(completedAt),
      colorValue: Value(color.value),
      isRecurring: Value(isRecurring),
      recurrencePattern: Value(recurrencePattern),
      recurrenceDays: Value(recurrenceDays != null 
          ? const converters.IntListConverter().toSql(recurrenceDays!) 
          : null),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      isArchived: Value(isArchived),
    );
  }
}
