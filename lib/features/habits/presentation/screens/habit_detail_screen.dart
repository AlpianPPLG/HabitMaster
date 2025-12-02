import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/habit_entity.dart';
import '../providers/habit_providers.dart';
import '../widgets/streak_calendar.dart';
import 'habit_form_screen.dart';

class HabitDetailScreen extends ConsumerWidget {
  final HabitEntity habit;
  
  const HabitDetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the specific habit to get updates
    final habitAsync = ref.watch(getHabitUseCaseProvider(habit.id));
    
    // Watch logs for calendar
    final logsAsync = ref.watch(getHabitLogsUseCaseProvider(habit.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HabitFormScreen(habit: habit),
                ),
              );
            },
          ),
        ],
      ),
      body: habitAsync.when(
        data: (result) => result.fold(
          (failure) => Center(child: Text(failure.userMessage)),
          (updatedHabit) => _buildContent(context, updatedHabit, logsAsync),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
  
  Widget _buildContent(
    BuildContext context, 
    HabitEntity habit, 
    AsyncValue logsAsync,
  ) {
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        // Header Card
        _buildHeaderCard(habit),
        const SizedBox(height: AppConstants.spacingLg),
        
        // Stats Row
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Current Streak',
                '${habit.currentStreak}',
                Icons.local_fire_department,
                AppColors.streakFire,
              ),
            ),
            const SizedBox(width: AppConstants.spacingMd),
            Expanded(
              child: _buildStatCard(
                'Longest Streak',
                '${habit.longestStreak}',
                Icons.emoji_events,
                Colors.amber,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spacingMd),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Total Done',
                '${habit.totalCompletions}',
                Icons.check_circle,
                Colors.green,
              ),
            ),
            const SizedBox(width: AppConstants.spacingMd),
            Expanded(
              child: _buildStatCard(
                'Completion Rate',
                '${_calculateRate(habit)}%',
                Icons.pie_chart,
                Colors.blue,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppConstants.spacingLg),
        
        // Calendar
        Text(
          'History',
          style: GoogleFonts.inter(
            fontSize: AppConstants.fontLg,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        logsAsync.when(
          data: (result) => result.fold(
            (failure) => Text('Failed to load history: ${failure.userMessage}'),
            (logs) => StreakCalendar(
              completionDates: logs.map((l) => l.completionDate).toList(),
              color: habit.color,
            ),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => Text('Error loading history: $e'),
        ),
      ],
    );
  }
  
  Widget _buildHeaderCard(HabitEntity habit) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingLg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [habit.color.withOpacity(0.8), habit.color.withOpacity(0.4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Text(
              habit.icon,
              style: const TextStyle(fontSize: 40),
            ),
          ),
          const SizedBox(width: AppConstants.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit.name,
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                if (habit.description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    habit.description!,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    habit.frequencyText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
  
  int _calculateRate(HabitEntity habit) {
    // Simple calculation for now
    if (habit.totalCompletions == 0) return 0;
    // In a real app, this would be more complex based on creation date and frequency
    return 100; // Placeholder
  }
}
