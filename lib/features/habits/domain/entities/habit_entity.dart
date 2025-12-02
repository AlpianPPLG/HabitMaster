import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import '../../../core/util/json_converters.dart';

part 'habit_entity.freezed.dart';
part 'habit_entity.g.dart';

/// Habit frequency enum
enum HabitFrequency {
  daily,
  weekly,
  custom;
  
  String get displayName {
    switch (this) {
      case HabitFrequency.daily:
        return 'Daily';
      case HabitFrequency.weekly:
        return 'Weekly';
      case HabitFrequency.custom:
        return 'Custom';
    }
  }
}

/// Habit entity - Pure business logic model
@freezed
class HabitEntity with _$HabitEntity {
  const factory HabitEntity({
    required String id,
    required String name,
    String? description,
    @ColorConverter() required Color color,
    required String icon,
    required HabitFrequency frequency,
    required List<int> targetDays, // Weekday numbers 1-7 (Monday-Sunday)
    required int goalCount,
    required bool hasReminder,
    @TimeOfDayConverter() TimeOfDay? reminderTime,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isArchived,
    required int currentStreak,
    required int longestStreak,
    required int totalCompletions,
  }) = _HabitEntity;
  
  factory HabitEntity.fromJson(Map<String, dynamic> json) =>
      _$HabitEntityFromJson(json);
}

extension HabitEntityX on HabitEntity {
  /// Check if habit should be done today
  bool get isDueToday {
    final today = DateTime.now().weekday;
    return targetDays.contains(today);
  }
  
  /// Check if habit should be done on a specific date
  bool isDueOnDate(DateTime date) {
    return targetDays.contains(date.weekday);
  }
  
  /// Get frequency display text
  String get frequencyText {
    switch (frequency) {
      case HabitFrequency.daily:
        return 'Every day';
      case HabitFrequency.weekly:
        if (targetDays.length == 7) {
          return 'Every day';
        } else if (targetDays.length == 1) {
          return 'Every ${_getWeekdayName(targetDays.first)}';
        } else {
          return '${targetDays.length} days a week';
        }
      case HabitFrequency.custom:
        if (targetDays.isEmpty) {
          return 'No schedule';
        } else if (targetDays.length == 7) {
          return 'Every day';
        } else {
          return targetDays.map((d) => _getWeekdayNameShort(d)).join(', ');
        }
    }
  }
  
  /// Get streak level
  String get streakLevel {
    if (currentStreak < 7) {
      return 'Beginner';
    } else if (currentStreak < 30) {
      return 'Bronze';
    } else if (currentStreak < 100) {
      return 'Silver';
    } else if (currentStreak < 365) {
      return 'Gold';
    } else {
      return 'Platinum';
    }
  }
  
  /// Get streak emoji
  String get streakEmoji {
    if (currentStreak == 0) {
      return '💤';
    } else if (currentStreak < 7) {
      return '🔥';
    } else if (currentStreak < 30) {
      return '🔥🔥';
    } else if (currentStreak < 100) {
      return '🔥🔥🔥';
    } else {
      return '🏆';
    }
  }
  
  String _getWeekdayName(int weekday) {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return weekdays[weekday - 1];
  }
  
  String _getWeekdayNameShort(int weekday) {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[weekday - 1];
  }
}
