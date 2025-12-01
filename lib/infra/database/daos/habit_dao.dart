import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/habit_table.dart';
import '../tables/habit_log_table.dart';

part 'habit_dao.g.dart';

/// Data Access Object for Habits
/// Handles all database operations for habits and habit logs
@DriftAccessor(tables: [Habits, HabitLogs])
class HabitDao extends DatabaseAccessor<AppDatabase> with _$HabitDaoMixin {
  HabitDao(super.db);
  
  // ==================== HABIT CRUD ====================
  
  /// Get all active habits (not archived)
  Stream<List<HabitData>> watchAllHabits() {
    return (select(habits)
          ..where((h) => h.isArchived.equals(false))
          ..orderBy([
            (h) => OrderingTerm(expression: h.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }
  
  /// Get all habits including archived
  Stream<List<HabitData>> watchAllHabitsIncludingArchived() {
    return (select(habits)
          ..orderBy([
            (h) => OrderingTerm(expression: h.isArchived),
            (h) => OrderingTerm(expression: h.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }
  
  /// Get a single habit by ID
  Stream<HabitData?> watchHabit(String id) {
    return (select(habits)..where((h) => h.id.equals(id))).watchSingleOrNull();
  }
  
  /// Get a single habit by ID (one-time fetch)
  Future<HabitData?> getHabit(String id) {
    return (select(habits)..where((h) => h.id.equals(id))).getSingleOrNull();
  }
  
  /// Create a new habit
  Future<void> createHabit(HabitsCompanion habit) {
    return into(habits).insert(habit);
  }
  
  /// Update an existing habit
  Future<bool> updateHabit(HabitsCompanion habit) {
    return update(habits).replace(habit);
  }
  
  /// Delete a habit and all its logs
  Future<void> deleteHabit(String id) async {
    await transaction(() async {
      // Delete all logs for this habit
      await (delete(habitLogs)..where((log) => log.habitId.equals(id))).go();
      // Delete the habit
      await (delete(habits)..where((h) => h.id.equals(id))).go();
    });
  }
  
  /// Archive a habit (soft delete)
  Future<void> archiveHabit(String id) {
    return (update(habits)..where((h) => h.id.equals(id))).write(
      const HabitsCompanion(
        isArchived: Value(true),
        updatedAt: Value.absentIfNull(null),
      ),
    );
  }
  
  /// Unarchive a habit
  Future<void> unarchiveHabit(String id) {
    return (update(habits)..where((h) => h.id.equals(id))).write(
      const HabitsCompanion(
        isArchived: Value(false),
        updatedAt: Value.absentIfNull(null),
      ),
    );
  }
  
  // ==================== HABIT LOGS ====================
  
  /// Get all logs for a habit
  Stream<List<HabitLogData>> watchHabitLogs(String habitId) {
    return (select(habitLogs)
          ..where((log) => log.habitId.equals(habitId))
          ..orderBy([
            (log) => OrderingTerm(expression: log.completionDate, mode: OrderingMode.desc),
          ]))
        .watch();
  }
  
  /// Get logs for a habit in a date range
  Future<List<HabitLogData>> getHabitLogsInRange({
    required String habitId,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return (select(habitLogs)
          ..where((log) =>
              log.habitId.equals(habitId) &
              log.completionDate.isBiggerOrEqualValue(startDate) &
              log.completionDate.isSmallerOrEqualValue(endDate))
          ..orderBy([
            (log) => OrderingTerm(expression: log.completionDate),
          ]))
        .get();
  }
  
  /// Check if habit is completed on a specific date
  Future<bool> isHabitCompletedOnDate({
    required String habitId,
    required DateTime date,
  }) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final result = await (select(habitLogs)
          ..where((log) =>
              log.habitId.equals(habitId) &
              log.completionDate.equals(normalizedDate)))
        .getSingleOrNull();
    return result != null;
  }
  
  /// Mark habit as complete for a specific date
  Future<void> completeHabit({
    required String habitId,
    required DateTime date,
    String? note,
  }) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    // Check if already completed
    final existing = await (select(habitLogs)
          ..where((log) =>
              log.habitId.equals(habitId) &
              log.completionDate.equals(normalizedDate)))
        .getSingleOrNull();
    
    if (existing != null) {
      // Already completed, do nothing or update note
      if (note != null) {
        await (update(habitLogs)..where((log) => log.id.equals(existing.id)))
            .write(HabitLogsCompanion(note: Value(note)));
      }
      return;
    }
    
    // Create new completion log
    await into(habitLogs).insert(
      HabitLogsCompanion.insert(
        id: _generateId(),
        habitId: habitId,
        completedAt: DateTime.now(),
        completionDate: normalizedDate,
        note: Value(note),
        createdAt: DateTime.now(),
      ),
    );
    
    // Update habit streak stats
    await _updateHabitStats(habitId);
  }
  
  /// Uncomplete a habit for a specific date
  Future<void> uncompleteHabit({
    required String habitId,
    required DateTime date,
  }) async {
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    await (delete(habitLogs)
          ..where((log) =>
              log.habitId.equals(habitId) &
              log.completionDate.equals(normalizedDate)))
        .go();
    
    // Update habit streak stats
    await _updateHabitStats(habitId);
  }
  
  /// Update habit statistics (streak, total completions)
  Future<void> _updateHabitStats(String habitId) async {
    final logs = await (select(habitLogs)
          ..where((log) => log.habitId.equals(habitId))
          ..orderBy([
            (log) => OrderingTerm(expression: log.completionDate),
          ]))
        .get();
    
    final totalCompletions = logs.length;
    final currentStreak = _calculateCurrentStreak(logs);
    final longestStreak = _calculateLongestStreak(logs);
    
    await (update(habits)..where((h) => h.id.equals(habitId))).write(
      HabitsCompanion(
        currentStreak: Value(currentStreak),
        longestStreak: Value(longestStreak),
        totalCompletions: Value(totalCompletions),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
  
  /// Calculate current streak from logs
  int _calculateCurrentStreak(List<HabitLogData> logs) {
    if (logs.isEmpty) return 0;
    
    final sortedLogs = logs.toList()
      ..sort((a, b) => b.completionDate.compareTo(a.completionDate));
    
    final today = _normalizeDate(DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));
    
    // Check if completed today or yesterday
    final latestDate = _normalizeDate(sortedLogs.first.completionDate);
    if (!latestDate.isAtSameMomentAs(today) && 
        !latestDate.isAtSameMomentAs(yesterday)) {
      return 0;
    }
    
    var streak = 0;
    var checkDate = today;
    
    for (final log in sortedLogs) {
      final logDate = _normalizeDate(log.completionDate);
      if (logDate.isAtSameMomentAs(checkDate)) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else if (logDate.isBefore(checkDate)) {
        break;
      }
    }
    
    return streak;
  }
  
  /// Calculate longest streak from logs
  int _calculateLongestStreak(List<HabitLogData> logs) {
    if (logs.isEmpty) return 0;
    
    final sortedLogs = logs.toList()
      ..sort((a, b) => a.completionDate.compareTo(b.completionDate));
    
    var longestStreak = 1;
    var currentStreak = 1;
    
    for (var i = 1; i < sortedLogs.length; i++) {
      final prevDate = _normalizeDate(sortedLogs[i - 1].completionDate);
      final currDate = _normalizeDate(sortedLogs[i].completionDate);
      
      final daysDiff = currDate.difference(prevDate).inDays;
      
      if (daysDiff == 1) {
        currentStreak++;
        if (currentStreak > longestStreak) {
          longestStreak = currentStreak;
        }
      } else if (daysDiff > 1) {
        currentStreak = 1;
      }
    }
    
    return longestStreak;
  }
  
  DateTime _normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
