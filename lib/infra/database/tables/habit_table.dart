import 'package:drift/drift.dart';

/// Habit table definition
@DataClassName('HabitData')
class Habits extends Table {
  // Primary key
  TextColumn get id => text()();
  
  // Basic info
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get description => text().withLength(max: 200).nullable()();
  
  // Visual
  IntColumn get colorValue => integer()();
  TextColumn get icon => text().withDefault(const Constant('🎯'))();
  
  // Frequency settings
  TextColumn get frequency => text()(); // 'daily', 'weekly', 'custom'
  TextColumn get targetDays => text()(); // JSON array of weekday numbers [1-7]
  IntColumn get goalCount => integer().withDefault(const Constant(1))();
  
  // Reminder settings
  BoolColumn get hasReminder => boolean().withDefault(const Constant(false))();
  TextColumn get reminderTime => text().nullable()(); // HH:mm format
  
  // Metadata
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  
  // Streak tracking (cached values for performance)
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestStreak => integer().withDefault(const Constant(0))();
  IntColumn get totalCompletions => integer().withDefault(const Constant(0))();
  
  @override
  Set<Column> get primaryKey => {id};
}
