import 'dart:math' as math;

/// Streak calculation utilities
class StreakHelper {
  StreakHelper._();
  
  /// Calculate current streak from completion dates
  /// Returns the number of consecutive days up to today
  static int calculateCurrentStreak(List<DateTime> completionDates) {
    if (completionDates.isEmpty) return 0;
    
    // Sort dates in descending order
    final sortedDates = completionDates.toList()
      ..sort((a, b) => b.compareTo(a));
    
    final today = _normalizeDate(DateTime.now());
    var currentStreak = 0;
    var checkDate = today;
    
    // Check if today or yesterday was completed
    if (!_containsDate(sortedDates, today) && 
        !_containsDate(sortedDates, today.subtract(const Duration(days: 1)))) {
      return 0;
    }
    
    // Count consecutive days backwards from today
    while (_containsDate(sortedDates, checkDate)) {
      currentStreak++;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }
    
    return currentStreak;
  }
  
  /// Calculate longest streak from completion dates
  static int calculateLongestStreak(List<DateTime> completionDates) {
    if (completionDates.isEmpty) return 0;
    
    // Sort dates in ascending order
    final sortedDates = completionDates.toList()
      ..sort((a, b) => a.compareTo(b));
    
    var longestStreak = 1;
    var currentStreak = 1;
    
    for (var i = 1; i < sortedDates.length; i++) {
      final prevDate = _normalizeDate(sortedDates[i - 1]);
      final currDate = _normalizeDate(sortedDates[i]);
      
      final daysDiff = currDate.difference(prevDate).inDays;
      
      if (daysDiff == 1) {
        // Consecutive day
        currentStreak++;
        longestStreak = math.max(longestStreak, currentStreak);
      } else if (daysDiff > 1) {
        // Gap in streak
        currentStreak = 1;
      }
      // If daysDiff == 0, it's the same day (duplicate), skip
    }
    
    return longestStreak;
  }
  
  /// Calculate completion rate for a date range
  /// Returns percentage (0-100)
  static double calculateCompletionRate({
    required List<DateTime> completionDates,
    required DateTime startDate,
    required DateTime endDate,
    required List<int> targetDays, // Days of week (1-7) when habit should be done
  }) {
    if (targetDays.isEmpty) return 0.0;
    
    final normalizedStart = _normalizeDate(startDate);
    final normalizedEnd = _normalizeDate(endDate);
    
    // Count expected days
    var expectedDays = 0;
    var currentDate = normalizedStart;
    
    while (currentDate.isBefore(normalizedEnd) || 
           currentDate.isAtSameMomentAs(normalizedEnd)) {
      if (targetDays.contains(currentDate.weekday)) {
        expectedDays++;
      }
      currentDate = currentDate.add(const Duration(days: 1));
    }
    
    if (expectedDays == 0) return 0.0;
    
    // Count completed days
    var completedDays = 0;
    for (final date in completionDates) {
      final normalizedDate = _normalizeDate(date);
      if ((normalizedDate.isAfter(normalizedStart) || 
           normalizedDate.isAtSameMomentAs(normalizedStart)) &&
          (normalizedDate.isBefore(normalizedEnd) || 
           normalizedDate.isAtSameMomentAs(normalizedEnd)) &&
          targetDays.contains(normalizedDate.weekday)) {
        completedDays++;
      }
    }
    
    return (completedDays / expectedDays) * 100;
  }
  
  /// Get streak status message
  static String getStreakMessage(int streak) {
    if (streak == 0) {
      return "Start your streak today!";
    } else if (streak == 1) {
      return "Great start! Keep it up!";
    } else if (streak < 7) {
      return "You're building momentum! 🔥";
    } else if (streak < 30) {
      return "Amazing! You're on fire! 🔥🔥";
    } else if (streak < 100) {
      return "Incredible dedication! 🔥🔥🔥";
    } else {
      return "Legendary streak! 🏆";
    }
  }
  
  /// Get streak level based on count
  static String getStreakLevel(int streak) {
    if (streak < 7) {
      return "Beginner";
    } else if (streak < 30) {
      return "Bronze";
    } else if (streak < 100) {
      return "Silver";
    } else if (streak < 365) {
      return "Gold";
    } else {
      return "Platinum";
    }
  }
  
  /// Check if habit is completed today
  static bool isCompletedToday(List<DateTime> completionDates) {
    final today = _normalizeDate(DateTime.now());
    return _containsDate(completionDates, today);
  }
  
  /// Check if habit was completed on a specific date
  static bool isCompletedOnDate(List<DateTime> completionDates, DateTime date) {
    final normalizedDate = _normalizeDate(date);
    return _containsDate(completionDates, normalizedDate);
  }
  
  /// Get missing days in current month
  static List<DateTime> getMissingDaysInMonth({
    required List<DateTime> completionDates,
    required List<int> targetDays,
    DateTime? month,
  }) {
    final targetMonth = month ?? DateTime.now();
    final startOfMonth = DateTime(targetMonth.year, targetMonth.month, 1);
    final endOfMonth = DateTime(targetMonth.year, targetMonth.month + 1, 0);
    
    final missingDays = <DateTime>[];
    var currentDate = startOfMonth;
    
    while (currentDate.isBefore(endOfMonth) || 
           currentDate.isAtSameMomentAs(endOfMonth)) {
      if (targetDays.contains(currentDate.weekday) &&
          !_containsDate(completionDates, currentDate) &&
          currentDate.isBefore(DateTime.now())) {
        missingDays.add(currentDate);
      }
      currentDate = currentDate.add(const Duration(days: 1));
    }
    
    return missingDays;
  }
  
  /// Normalize date to remove time component
  static DateTime _normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  /// Check if list contains a specific date (ignoring time)
  static bool _containsDate(List<DateTime> dates, DateTime target) {
    final normalizedTarget = _normalizeDate(target);
    return dates.any((date) => 
      _normalizeDate(date).isAtSameMomentAs(normalizedTarget)
    );
  }
}
