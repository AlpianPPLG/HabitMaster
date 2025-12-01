import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/task_table.dart';

part 'task_dao.g.dart';

/// Data Access Object for Tasks
/// Handles all database operations for tasks
@DriftAccessor(tables: [Tasks])
class TaskDao extends DatabaseAccessor<AppDatabase> with _$TaskDaoMixin {
  TaskDao(super.db);
  
  // ==================== TASK CRUD ====================
  
  /// Get all active tasks (not archived, not completed)
  Stream<List<TaskData>> watchActiveTasks() {
    return (select(tasks)
          ..where((t) => t.isArchived.equals(false) & t.isCompleted.equals(false))
          ..orderBy([
            (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
            (t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }
  
  /// Get completed tasks
  Stream<List<TaskData>> watchCompletedTasks() {
    return (select(tasks)
          ..where((t) => t.isCompleted.equals(true) & t.isArchived.equals(false))
          ..orderBy([
            (t) => OrderingTerm(expression: t.completedAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }
  
  /// Get all tasks including archived
  Stream<List<TaskData>> watchAllTasks() {
    return (select(tasks)
          ..orderBy([
            (t) => OrderingTerm(expression: t.isArchived),
            (t) => OrderingTerm(expression: t.isCompleted),
            (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
          ]))
        .watch();
  }
  
  /// Get tasks by priority
  Stream<List<TaskData>> watchTasksByPriority(String priority) {
    return (select(tasks)
          ..where((t) =>
              t.priority.equals(priority) &
              t.isArchived.equals(false) &
              t.isCompleted.equals(false))
          ..orderBy([
            (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
          ]))
        .watch();
  }
  
  /// Get tasks due today
  Stream<List<TaskData>> watchTasksDueToday() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
    
    return (select(tasks)
          ..where((t) =>
              t.dueDate.isBiggerOrEqualValue(startOfDay) &
              t.dueDate.isSmallerOrEqualValue(endOfDay) &
              t.isArchived.equals(false) &
              t.isCompleted.equals(false))
          ..orderBy([
            (t) => OrderingTerm(expression: t.priority),
          ]))
        .watch();
  }
  
  /// Get overdue tasks
  Stream<List<TaskData>> watchOverdueTasks() {
    final now = DateTime.now();
    
    return (select(tasks)
          ..where((t) =>
              t.dueDate.isSmallerThanValue(now) &
              t.isArchived.equals(false) &
              t.isCompleted.equals(false))
          ..orderBy([
            (t) => OrderingTerm(expression: t.dueDate, mode: OrderingMode.asc),
          ]))
        .watch();
  }
  
  /// Get a single task by ID
  Stream<TaskData?> watchTask(String id) {
    return (select(tasks)..where((t) => t.id.equals(id))).watchSingleOrNull();
  }
  
  /// Get a single task by ID (one-time fetch)
  Future<TaskData?> getTask(String id) {
    return (select(tasks)..where((t) => t.id.equals(id))).getSingleOrNull();
  }
  
  /// Create a new task
  Future<void> createTask(TasksCompanion task) {
    return into(tasks).insert(task);
  }
  
  /// Update an existing task
  Future<bool> updateTask(TasksCompanion task) {
    return update(tasks).replace(task);
  }
  
  /// Delete a task
  Future<void> deleteTask(String id) {
    return (delete(tasks)..where((t) => t.id.equals(id))).go();
  }
  
  /// Archive a task (soft delete)
  Future<void> archiveTask(String id) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        isArchived: const Value(true),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
  
  /// Unarchive a task
  Future<void> unarchiveTask(String id) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        isArchived: const Value(false),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
  
  /// Mark task as complete
  Future<void> completeTask(String id) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      TasksCompanion(
        isCompleted: const Value(true),
        completedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
  
  /// Mark task as incomplete
  Future<void> uncompleteTask(String id) {
    return (update(tasks)..where((t) => t.id.equals(id))).write(
      const TasksCompanion(
        isCompleted: Value(false),
        completedAt: Value(null),
        updatedAt: Value.absentIfNull(null),
      ),
    );
  }
  
  /// Get task statistics
  Future<TaskStatistics> getTaskStatistics() async {
    final allTasks = await (select(tasks)
          ..where((t) => t.isArchived.equals(false)))
        .get();
    
    final total = allTasks.length;
    final completed = allTasks.where((t) => t.isCompleted).length;
    final active = total - completed;
    
    final now = DateTime.now();
    final overdue = allTasks
        .where((t) =>
            !t.isCompleted &&
            t.dueDate != null &&
            t.dueDate!.isBefore(now))
        .length;
    
    final highPriority = allTasks
        .where((t) => !t.isCompleted && t.priority == 'high')
        .length;
    
    return TaskStatistics(
      total: total,
      completed: completed,
      active: active,
      overdue: overdue,
      highPriority: highPriority,
    );
  }
}

/// Task statistics data class
class TaskStatistics {
  final int total;
  final int completed;
  final int active;
  final int overdue;
  final int highPriority;
  
  TaskStatistics({
    required this.total,
    required this.completed,
    required this.active,
    required this.overdue,
    required this.highPriority,
  });
  
  double get completionRate => total > 0 ? (completed / total) * 100 : 0.0;
}
