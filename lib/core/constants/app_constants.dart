/// App-wide duration and animation constants
class AppDurations {
  AppDurations._();
  
  // Animation Durations
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
  
  // Transition Durations
  static const Duration pageTransition = Duration(milliseconds: 350);
  static const Duration dialogTransition = Duration(milliseconds: 250);
  static const Duration bottomSheetTransition = Duration(milliseconds: 300);
  
  // Debounce Durations
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const Duration inputDebounce = Duration(milliseconds: 300);
  
  // Notification Durations
  static const Duration snackbarShort = Duration(seconds: 2);
  static const Duration snackbarLong = Duration(seconds: 4);
  static const Duration toastDuration = Duration(seconds: 3);
  
  // Shimmer Duration
  static const Duration shimmer = Duration(milliseconds: 1500);
  
  // Auto-refresh Durations
  static const Duration autoRefresh = Duration(minutes: 5);
  static const Duration streakCheck = Duration(hours: 1);
}

/// App-wide numeric constants
class AppConstants {
  AppConstants._();
  
  // Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;
  
  // Border Radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusRound = 999.0;
  
  // Icon Sizes
  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;
  static const double iconXxl = 64.0;
  
  // Font Sizes
  static const double fontXs = 12.0;
  static const double fontSm = 14.0;
  static const double fontMd = 16.0;
  static const double fontLg = 18.0;
  static const double fontXl = 24.0;
  static const double fontXxl = 32.0;
  static const double fontDisplay = 48.0;
  
  // Elevation
  static const double elevationNone = 0.0;
  static const double elevationSm = 2.0;
  static const double elevationMd = 4.0;
  static const double elevationLg = 8.0;
  static const double elevationXl = 16.0;
  
  // Opacity
  static const double opacityDisabled = 0.38;
  static const double opacityMedium = 0.6;
  static const double opacityHigh = 0.87;
  
  // Blur
  static const double blurSm = 4.0;
  static const double blurMd = 8.0;
  static const double blurLg = 16.0;
  static const double blurXl = 24.0;
  
  // Streak Thresholds
  static const int streakBronze = 7;
  static const int streakSilver = 30;
  static const int streakGold = 100;
  static const int streakPlatinum = 365;
  
  // Limits
  static const int maxHabitNameLength = 50;
  static const int maxDescriptionLength = 200;
  static const int maxHabitsPerDay = 20;
  static const int maxTasksPerDay = 50;
  
  // Database
  static const String databaseName = 'habit_master.db';
  static const int databaseVersion = 1;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
}
