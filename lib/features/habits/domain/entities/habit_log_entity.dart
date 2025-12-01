import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_log_entity.freezed.dart';
part 'habit_log_entity.g.dart';

/// Habit completion log entity
@freezed
class HabitLogEntity with _$HabitLogEntity {
  const factory HabitLogEntity({
    required String id,
    required String habitId,
    required DateTime completedAt,
    required DateTime completionDate,
    String? note,
    required DateTime createdAt,
  }) = _HabitLogEntity;
  
  factory HabitLogEntity.fromJson(Map<String, dynamic> json) =>
      _$HabitLogEntityFromJson(json);
}

extension HabitLogEntityX on HabitLogEntity {
  /// Check if this log is for today
  bool get isToday {
    final now = DateTime.now();
    return completionDate.year == now.year &&
           completionDate.month == now.month &&
           completionDate.day == now.day;
  }
  
  /// Check if this log is for yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return completionDate.year == yesterday.year &&
           completionDate.month == yesterday.month &&
           completionDate.day == yesterday.day;
  }
  
  /// Get relative time string
  String get relativeTime {
    final now = DateTime.now();
    final difference = now.difference(completedAt);
    
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${(difference.inDays / 7).floor()}w ago';
    }
  }
}
