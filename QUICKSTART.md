# HabitMaster Pro - Quick Start Guide

## Prerequisites

1. **Flutter SDK** (3.8.1 or higher)
2. **Dart SDK** (3.8.1 or higher)
3. **Windows Developer Mode** (for Windows development)
   - Run: `start ms-settings:developers`
   - Enable "Developer Mode"

## Setup Steps

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Run Code Generation

```bash
# Clean previous builds
dart run build_runner clean

# Generate code
dart run build_runner build --delete-conflicting-outputs
```

**Note**: If build_runner fails, see [Troubleshooting](#troubleshooting) section below.

### 3. Run the App

```bash
# For Windows
flutter run -d windows

# For Android
flutter run -d android

# For iOS (macOS only)
flutter run -d ios
```

## Project Structure

```
lib/
├── core/                    # Core utilities and constants
│   ├── constants/          # App-wide constants
│   ├── error/              # Error handling
│   ├── theme/              # App theming
│   └── util/               # Utility functions
├── features/               # Feature modules
│   ├── habits/            # Habit tracking feature
│   │   ├── data/          # Data layer (repositories, models)
│   │   ├── domain/        # Domain layer (entities, use cases)
│   │   └── presentation/  # UI layer (screens, widgets, providers)
│   ├── tasks/             # Task management feature
│   ├── dashboard/         # Main dashboard
│   └── statistics/        # Statistics and analytics
├── infra/                 # Infrastructure (database, DI)
│   └── database/          # Drift database setup
└── main.dart              # App entry point
```

## Architecture

HabitMaster Pro follows **Clean Architecture** principles:

1. **Domain Layer**: Business logic, entities, repository interfaces
2. **Data Layer**: Repository implementations, data sources, models
3. **Presentation Layer**: UI, state management, widgets

### Key Technologies

- **State Management**: Riverpod 2.6
- **Database**: Drift (SQLite)
- **Code Generation**: build_runner, freezed, riverpod_generator
- **Functional Programming**: dartz (Either type)
- **UI**: Material 3 with custom dark theme

## Features

### ✅ Implemented

- [x] Habit CRUD operations
- [x] Task CRUD operations
- [x] Streak calculation and tracking
- [x] Dark theme with modern design
- [x] Offline-first architecture
- [x] Reactive data streams

### 🚧 In Progress

- [ ] Habit completion UI
- [ ] Calendar view
- [ ] Statistics dashboard
- [ ] Charts and visualizations

### 📋 Planned

- [ ] Local notifications
- [ ] Data export/import
- [ ] Theme customization
- [ ] Search and filters
- [ ] Onboarding flow

## Development Workflow

### Adding a New Feature

1. **Domain Layer**
   ```
   features/new_feature/domain/
   ├── entities/           # Business models
   ├── repositories/       # Repository interfaces
   └── usecases/          # Business logic
   ```

2. **Data Layer**
   ```
   features/new_feature/data/
   ├── models/            # Data models
   ├── datasources/       # Data sources
   └── repositories/      # Repository implementations
   ```

3. **Presentation Layer**
   ```
   features/new_feature/presentation/
   ├── providers/         # Riverpod providers
   ├── screens/           # UI screens
   └── widgets/           # Reusable widgets
   ```

### Running Code Generation

After modifying files with:
- `@freezed` classes
- `@DriftDatabase` or `@DriftAccessor`
- `@riverpod` providers

Run:
```bash
dart run build_runner build --delete-conflicting-outputs
```

For continuous generation during development:
```bash
dart run build_runner watch --delete-conflicting-outputs
```

## Troubleshooting

### Build Runner Fails

**Problem**: `Failed to compile build script`

**Solutions**:

1. **Clean and rebuild**:
   ```bash
   dart run build_runner clean
   flutter clean
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```

2. **Delete cache**:
   ```bash
   # PowerShell
   Remove-Item -Recurse -Force .dart_tool
   del pubspec.lock
   flutter pub get
   ```

3. **Check dependency versions**:
   - Ensure `drift` and `drift_dev` versions match
   - Check for conflicts with `analyzer` versions
   - Try downgrading problematic packages

4. **Minimal test**:
   Create a minimal `build.yaml`:
   ```yaml
   targets:
     $default:
       builders:
         drift_dev:
           options:
             store_date_time_values_as_text: true
   ```

### App Won't Run on Windows

**Problem**: `Building with plugins requires symlink support`

**Solution**: Enable Windows Developer Mode
```bash
start ms-settings:developers
```

### Import Errors

**Problem**: `Target of URI doesn't exist: '*.g.dart'` or `'*.freezed.dart'`

**Solution**: Run code generation
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Database Errors

**Problem**: Database schema mismatch

**Solution**: 
1. Uninstall the app (clears database)
2. Or increment `schemaVersion` in `app_database.dart`
3. Implement migration in `onUpgrade`

## Testing

### Run All Tests

```bash
flutter test
```

### Run Specific Test

```bash
flutter test test/features/habits/domain/usecases/get_habits_usecase_test.dart
```

### Generate Coverage

```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

## Building for Production

### Android

```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### Windows

```bash
flutter build windows --release
```

### iOS (macOS only)

```bash
flutter build ios --release
```

## Code Style

### Formatting

```bash
dart format lib/ test/
```

### Analysis

```bash
flutter analyze
```

### Linting

The project uses `flutter_lints`. Configuration in `analysis_options.yaml`.

## Contributing

1. Follow Clean Architecture principles
2. Write tests for new features
3. Run `flutter analyze` before committing
4. Use meaningful commit messages
5. Update documentation

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [Drift Documentation](https://drift.simonbinder.eu/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## Support

For issues or questions:
1. Check [IMPLEMENTATION_STATUS.md](./IMPLEMENTATION_STATUS.md)
2. Review [PROGRESS.md](./PROGRESS.md)
3. Check existing issues
4. Create a new issue with details

## License

This project is for educational/personal use.

---

**Happy Coding! 🚀**
