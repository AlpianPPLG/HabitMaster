# 🚀 HabitMaster Pro - Action Plan

## Immediate Actions Required

### 1. Fix Code Generation (CRITICAL - Do This First!)

The app cannot run until code generation works. Try these solutions in order:

#### Solution A: Use Stable Versions (Recommended)
```yaml
# In pubspec.yaml, replace dev_dependencies section:
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  
  # Use older, more stable versions
  build_runner: ^2.3.3
  drift_dev: ^2.14.0
  freezed: ^2.4.5
  json_serializable: ^6.7.1
  riverpod_generator: ^2.3.9
```

Then run:
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

#### Solution B: Build Step by Step
```bash
# 1. First, try building only Drift
dart run build_runner build --build-filter="lib/infra/database/**"

# 2. If that works, try Freezed
dart run build_runner build --build-filter="lib/**/entities/**"

# 3. Finally, try Riverpod
dart run build_runner build --build-filter="lib/**/providers/**"

# 4. If all work separately, build everything
dart run build_runner build --delete-conflicting-outputs
```

#### Solution C: Minimal build.yaml
Create or replace `build.yaml`:
```yaml
targets:
  $default:
    builders:
      drift_dev:
        enabled: true
        options:
          store_date_time_values_as_text: true
      freezed:
        enabled: true
      riverpod_generator:
        enabled: true
      json_serializable:
        enabled: true
```

### 2. Enable Windows Developer Mode

Required to run Flutter on Windows:
```bash
start ms-settings:developers
```
Then toggle "Developer Mode" to ON.

### 3. Test the App

Once build_runner succeeds:
```bash
flutter run -d windows
```

## What You Should See

When the app runs successfully:
1. A dark-themed app with bottom navigation
2. Three tabs: Habits, Tasks, Statistics
3. Empty state on Habits tab (no habits yet)
4. Floating action button to add habits

## Next Development Tasks

### Task 1: Create Habit Form Screen (4-6 hours)

**File**: `lib/features/habits/presentation/screens/habit_form_screen.dart`

**Features Needed**:
- Text fields for name and description
- Icon picker (emoji selector)
- Color picker
- Frequency selector (Daily/Weekly/Custom)
- Day selector for weekly/custom
- Goal count input
- Reminder toggle and time picker
- Save button

**Reference**: Use `habit_entity.dart` to see all required fields

### Task 2: Complete Habit Detail Screen (3-4 hours)

**File**: `lib/features/habits/presentation/screens/habit_detail_screen.dart`

**Features Needed**:
- Display habit info
- Calendar view showing completion history
- Streak statistics (current, longest, total)
- Completion rate chart
- Edit and delete buttons
- List of recent completions

**Packages to Use**:
- `table_calendar` for calendar view
- `fl_chart` for statistics charts

### Task 3: Implement Task Screens (4-5 hours)

**Files**:
- `lib/features/tasks/presentation/screens/task_list_screen.dart`
- `lib/features/tasks/presentation/screens/task_form_screen.dart`

**Features Needed**:
- Task list with filters (all, active, completed)
- Priority badges (high/medium/low)
- Due date display
- Task form with all fields
- Swipe to complete/delete

### Task 4: Statistics Dashboard (3-4 hours)

**File**: `lib/features/statistics/presentation/screens/statistics_screen.dart`

**Features Needed**:
- Overall completion rate
- Habits performance chart
- Tasks completion trends
- Streak heatmap (GitHub-style)
- Best performing habits

## Code Examples

### Example: Adding Navigation to Habit Form

In `habit_list_screen.dart`, update the FAB:
```dart
floatingActionButton: FloatingActionButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HabitFormScreen(),
      ),
    );
  },
  child: const Icon(Icons.add),
),
```

### Example: Using Riverpod Provider

To fetch habits in a widget:
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final habitsAsync = ref.watch(getHabitsUseCaseProvider).call();
  
  return StreamBuilder(
    stream: habitsAsync,
    builder: (context, snapshot) {
      // Handle loading, error, and data states
    },
  );
}
```

### Example: Creating a Habit

```dart
final habit = HabitEntity(
  id: const Uuid().v4(),
  name: nameController.text,
  description: descriptionController.text,
  color: selectedColor,
  icon: selectedIcon,
  frequency: selectedFrequency,
  targetDays: selectedDays,
  goalCount: goalCount,
  hasReminder: hasReminder,
  reminderTime: reminderTime,
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
  isArchived: false,
  currentStreak: 0,
  longestStreak: 0,
  totalCompletions: 0,
);

await ref.read(createHabitUseCaseProvider).call(habit);
```

## Testing Checklist

Once UI is complete, test these flows:

- [ ] Create a new habit
- [ ] View habit list
- [ ] Complete a habit for today
- [ ] View habit details
- [ ] Edit a habit
- [ ] Delete a habit
- [ ] Create a task
- [ ] Complete a task
- [ ] View statistics
- [ ] Check streak calculation
- [ ] Test with multiple habits
- [ ] Test with different frequencies

## Common Issues & Solutions

### Issue: "Target of URI doesn't exist"
**Solution**: Run `dart run build_runner build --delete-conflicting-outputs`

### Issue: "No provider found"
**Solution**: Ensure `ProviderScope` wraps your app in `main.dart` (already done)

### Issue: Database errors
**Solution**: Uninstall and reinstall the app to reset database

### Issue: Hot reload not working
**Solution**: Use hot restart (Shift+R) instead of hot reload (R)

## Resources

- **Flutter Docs**: https://docs.flutter.dev/
- **Riverpod Docs**: https://riverpod.dev/
- **Drift Docs**: https://drift.simonbinder.eu/
- **Material 3**: https://m3.material.io/

## Project Files Reference

All your code is organized in:
```
lib/
├── core/           - Utilities, constants, theme
├── infra/          - Database, DI
├── features/       - Habits, Tasks, Dashboard, Statistics
└── main.dart       - App entry point
```

Key files to reference:
- `habit_entity.dart` - See habit structure
- `habit_dao.dart` - See available database methods
- `habit_providers.dart` - See available providers
- `app_colors.dart` - Use these colors in UI
- `app_constants.dart` - Use these spacing/sizing values

## Success Criteria

You'll know you're done when:
- ✅ Users can create and manage habits
- ✅ Users can complete habits and see streaks
- ✅ Users can create and manage tasks
- ✅ Statistics show meaningful data
- ✅ App works offline
- ✅ UI is smooth and responsive

## Estimated Timeline

- Fix build_runner: 1-3 hours
- Habit UI: 8-10 hours
- Task UI: 6-8 hours
- Statistics: 4-6 hours
- Polish & testing: 4-6 hours

**Total: 23-33 hours to complete MVP**

---

**You've got this! The hard part (architecture) is done. Now it's just UI implementation! 💪**
