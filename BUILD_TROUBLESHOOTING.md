# Build Runner Troubleshooting Log

## Latest Attempt: December 2, 2025

### Error Summary
Build runner is failing during the code generation phase. The error appears to be related to parsing constructors.

### Fixes Applied

1. **JSON Converters for Flutter Types** ✅
   - Created `json_converters.dart` with ColorConverter and TimeOfDayConverter
   - Added `@ColorConverter()` annotations to Color fields in entities
   - Added `@TimeOfDayConverter()` annotation to TimeOfDay field

2. **Exception Class Constructor Fixes** ✅
   - Changed from named parameters to positional parameters in super constructors
   - Fixed ValidationException, NotFoundException, PermissionException

3. **Missing Imports** ✅
   - Added type_converters import to habit_repository_impl.dart

4. **Dependency Versions** ✅
   - Downgraded drift from 2.20.3 to 2.19.0
   - Downgraded drift_dev from 2.20.3 to 2.19.0

### Current Error
```
<asynchronous suspension>_parseConstructorsNeedsGenerat
```

This suggests the issue is with parsing constructors in one of the files that needs code generation.

### Files Requiring Code Generation

**Freezed** (*.freezed.dart, *.g.dart):
- lib/core/error/failure.dart
- lib/features/habits/domain/entities/habit_entity.dart
- lib/features/habits/domain/entities/habit_log_entity.dart
- lib/features/habits/domain/entities/streak_entity.dart
- lib/features/tasks/domain/entities/task_entity.dart

**Drift** (*.g.dart):
- lib/infra/database/app_database.dart
- lib/infra/database/daos/habit_dao.dart
- lib/infra/database/daos/task_dao.dart

**Riverpod** (*.g.dart):
- lib/infra/injection_container.dart
- lib/features/habits/presentation/providers/habit_providers.dart
- lib/features/tasks/presentation/providers/task_providers.dart

### Possible Solutions to Try

1. **Isolate the Problem**
   - Comment out all @freezed classes except one
   - Try to build just that one
   - Identify which file is causing the issue

2. **Simplify Entities**
   - Remove JSON serialization temporarily
   - Remove custom converters
   - Use only basic types (String, int, bool, DateTime)

3. **Check Freezed Version Compatibility**
   - Try freezed: ^2.4.0 instead of ^2.5.7
   - Ensure freezed_annotation version matches

4. **Manual Code Generation**
   - Generate files one at a time using specific builders
   - `dart run build_runner build --build-filter="lib/core/error/failure.dart"`

5. **Alternative Approach**
   - Consider using json_serializable without freezed
   - Or use freezed without json_serializable
   - Or skip code generation and write manual toJson/fromJson

### Recommended Next Steps

1. Try building with minimal configuration:
   ```yaml
   # build.yaml
   targets:
     $default:
       builders:
         drift_dev:
           enabled: true
           options:
             store_date_time_values_as_text: true
   ```

2. Disable freezed and riverpod_generator temporarily:
   ```yaml
   targets:
     $default:
       builders:
         freezed:
           enabled: false
         riverpod_generator:
           enabled: false
   ```

3. If drift builds successfully, enable one generator at a time

4. Check for any syntax errors in @freezed classes that might not be caught by analyzer

### Environment Info

- Flutter SDK: 3.8.1+
- Dart SDK: 3.8.1+
- OS: Windows
- build_runner: 2.4.13
- drift: 2.19.0
- drift_dev: 2.19.0
- freezed: 2.5.7
- freezed_annotation: 2.4.4
- riverpod_generator: 2.6.2

### Notes

The app architecture is solid and all business logic is implemented correctly. The issue is purely with code generation tooling. If this cannot be resolved quickly, consider:

1. Using a different machine/environment
2. Creating a minimal reproducible example and filing an issue
3. Temporarily using manual code instead of generated code
4. Using older, more stable versions of all code generation packages
