import 'package:flutter/material.dart';

/// App-wide color constants following modern design principles
class AppColors {
  AppColors._();

  // Primary Colors - Vibrant Purple Gradient
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5548E8);
  static const Color primaryLight = Color(0xFF8B84FF);
  
  // Secondary Colors - Complementary Teal
  static const Color secondary = Color(0xFF00D9C0);
  static const Color secondaryDark = Color(0xFF00BFA5);
  static const Color secondaryLight = Color(0xFF4DFFEA);
  
  // Accent Colors for Habits
  static const Color accentRed = Color(0xFFFF6B6B);
  static const Color accentOrange = Color(0xFFFF9F43);
  static const Color accentYellow = Color(0xFFFECA57);
  static const Color accentGreen = Color(0xFF1DD1A1);
  static const Color accentBlue = Color(0xFF54A0FF);
  static const Color accentPurple = Color(0xFFB794F6);
  static const Color accentPink = Color(0xFFFF6B9D);
  
  // Neutral Colors - Dark Mode Optimized
  static const Color background = Color(0xFF0F0F1E);
  static const Color backgroundSecondary = Color(0xFF1A1A2E);
  static const Color surface = Color(0xFF16213E);
  static const Color surfaceLight = Color(0xFF1F2937);
  
  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B3C1);
  static const Color textTertiary = Color(0xFF6B7280);
  
  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);
  
  // Streak Colors
  static const Color streakFire = Color(0xFFFF6B35);
  static const Color streakGold = Color(0xFFFFD700);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient streakGradient = LinearGradient(
    colors: [streakFire, streakGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [surface, surfaceLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Glassmorphism
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
}

/// Habit color options for user selection
class HabitColors {
  HabitColors._();
  
  static const List<Color> options = [
    AppColors.accentRed,
    AppColors.accentOrange,
    AppColors.accentYellow,
    AppColors.accentGreen,
    AppColors.accentBlue,
    AppColors.accentPurple,
    AppColors.accentPink,
    AppColors.primary,
  ];
  
  static const List<String> names = [
    'Red',
    'Orange',
    'Yellow',
    'Green',
    'Blue',
    'Purple',
    'Pink',
    'Violet',
  ];
}
