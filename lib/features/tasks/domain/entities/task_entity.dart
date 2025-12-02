import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../core/util/json_converters.dart';

part 'task_entity.freezed.dart';
part 'task_entity.g.dart';

enum TaskPriority {
  low,
  medium,
  high;
  
  String get displayName {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
  
  Color get color {
    switch (this) {
      case TaskPriority.low:
        return Colors.green;
      case TaskPriority.medium:
        return Colors.orange;
      case TaskPriority.high:
        return Colors.red;
    }
  }
}

@freezed
class TaskEntity with _$TaskEntity {
  const factory TaskEntity({
    required String id,
    required String name,
    String? description,
    required TaskPriority priority,
    DateTime? dueDate,
    required bool isCompleted,
    DateTime? completedAt,
    @ColorConverter() required Color color,
    required bool isRecurring,
    String? recurrencePattern,
    List<int>? recurrenceDays,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isArchived,
  }) = _TaskEntity;
  
  factory TaskEntity.fromJson(Map<String, dynamic> json) =>
      _$TaskEntityFromJson(json);
}

extension TaskEntityX on TaskEntity {
  bool get isOverdue {
    if (isCompleted || dueDate == null) return false;
    return dueDate!.isBefore(DateTime.now());
  }
  
  bool get isDueToday {
    if (dueDate == null) return false;
    final now = DateTime.now();
    return dueDate!.year == now.year &&
           dueDate!.month == now.month &&
           dueDate!.day == now.day;
  }
}
