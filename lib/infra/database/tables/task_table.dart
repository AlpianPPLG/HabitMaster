import 'package:drift/drift.dart';

/// Task table definition
@DataClassName('TaskData')
class Tasks extends Table {
  // Primary key
  TextColumn get id => text()();
  
  // Basic info
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get description => text().withLength(max: 200).nullable()();
  
  // Task details
  TextColumn get priority => text()(); // 'low', 'medium', 'high'
  DateTimeColumn get dueDate => dateTime().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  
  // Visual
  IntColumn get colorValue => integer()();
  
  // Recurring task settings (optional)
  BoolColumn get isRecurring => boolean().withDefault(const Constant(false))();
  TextColumn get recurrencePattern => text().nullable()(); // 'daily', 'weekly', 'monthly'
  TextColumn get recurrenceDays => text().nullable()(); // JSON array for custom days
  
  // Metadata
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}
