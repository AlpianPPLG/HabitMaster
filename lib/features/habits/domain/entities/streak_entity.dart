import 'package:freezed_annotation/freezed_annotation.dart';

part 'streak_entity.freezed.dart';
part 'streak_entity.g.dart';

/// Streak statistics entity
@freezed
class StreakEntity with _$StreakEntity {
  const factory StreakEntity({
    required int currentStreak,
    required int longestStreak,
    required int totalCompletions,
    required double completionRate,
    required List<DateTime> completionDates,
    required List<DateTime> missingDates,
  }) = _StreakEntity;
  
  factory StreakEntity.fromJson(Map<String, dynamic> json) =>
      _$StreakEntityFromJson(json);
}

extension StreakEntityX on StreakEntity {
  /// Get streak level
  String get level {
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
  
  /// Get motivational message
  String get message {
    if (currentStreak == 0) {
      return "Start your streak today!";
    } else if (currentStreak == 1) {
      return "Great start! Keep it up!";
    } else if (currentStreak < 7) {
      return "You're building momentum! 🔥";
    } else if (currentStreak < 30) {
      return "Amazing! You're on fire! 🔥🔥";
    } else if (currentStreak < 100) {
      return "Incredible dedication! 🔥🔥🔥";
    } else {
      return "Legendary streak! 🏆";
    }
  }
  
  /// Check if streak is active (completed today or yesterday)
  bool get isActive {
    if (completionDates.isEmpty) return false;
    
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    
    return completionDates.any((date) {
      final normalized = DateTime(date.year, date.month, date.day);
      return normalized.isAtSameMomentAs(today) || 
             normalized.isAtSameMomentAs(yesterday);
    });
  }
  
  /// Get completion rate as percentage string
  String get completionRateText {
    return '${completionRate.toStringAsFixed(1)}%';
  }
}
