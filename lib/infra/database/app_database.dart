import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/habit_table.dart';
import 'tables/habit_log_table.dart';
import 'tables/task_table.dart';
import 'daos/habit_dao.dart';
import 'daos/task_dao.dart';

part 'app_database.g.dart';

/// Main database class for HabitMaster Pro
/// Uses Drift for reactive SQLite persistence
@DriftDatabase(
  tables: [Habits, HabitLogs, Tasks],
  daos: [HabitDao, TaskDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  
  @override
  int get schemaVersion => 1;
  
  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // Handle future migrations here
        // Example:
        // if (from < 2) {
        //   await m.addColumn(habits, habits.newColumn);
        // }
      },
      beforeOpen: (details) async {
        // Enable foreign keys
        await customStatement('PRAGMA foreign_keys = ON');
        
        // Verify database integrity
        if (details.wasCreated) {
          // Database was just created
          print('Database created successfully');
        } else {
          // Database already existed
          print('Database opened successfully');
        }
      },
    );
  }
}

/// Opens a connection to the database
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'habit_master.db'));
    
    return NativeDatabase.createInBackground(file);
  });
}
