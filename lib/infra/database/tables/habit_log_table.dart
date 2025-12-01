import 'package:drift/drift.dart';

/// Habit completion log table
/// Records each time a habit is marked as complete
@DataClassName('HabitLogData')
class HabitLogs extends Table {
  // Primary key
  TextColumn get id => text()();
  
  // Foreign key to habit
  TextColumn get habitId => text()();
  
  // Completion details
  DateTimeColumn get completedAt => dateTime()();
  DateTimeColumn get completionDate => dateTime()(); // Normalized date (00:00:00)
  
  // Optional note
  TextColumn get note => text().nullable()();
  
  // Metadata
  DateTimeColumn get createdAt => dateTime()();
  
  @override
  Set<Column> get primaryKey => {id};
  
  @override
  List<Set<Column>> get uniqueKeys => [
    {habitId, completionDate}, // One completion per habit per day
  ];
}
