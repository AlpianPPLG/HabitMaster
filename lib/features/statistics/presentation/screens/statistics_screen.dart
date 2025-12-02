import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../habits/presentation/providers/habit_providers.dart';
import '../../tasks/presentation/providers/task_providers.dart';
import '../widgets/completion_chart.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(getHabitsUseCaseProvider).call();
    final tasksAsync = ref.watch(getTasksUseCaseProvider(completed: true));
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navStats),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.spacingMd),
        children: [
          _buildSectionTitle('Overview'),
          const SizedBox(height: AppConstants.spacingMd),
          
          // Summary Cards
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  context,
                  ref,
                  'Active Habits',
                  Icons.repeat,
                  AppColors.primary,
                  habitsAsync,
                ),
              ),
              const SizedBox(width: AppConstants.spacingMd),
              Expanded(
                child: _buildSummaryCard(
                  context,
                  ref,
                  'Completed Tasks',
                  Icons.check_circle,
                  Colors.green,
                  tasksAsync,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppConstants.spacingLg),
          
          // Weekly Performance
          _buildSectionTitle('Weekly Performance'),
          const SizedBox(height: AppConstants.spacingMd),
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Completion Rate',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingLg),
                const CompletionChart(
                  data: [65, 80, 45, 90, 75, 60, 85], // Placeholder data
                  labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: AppConstants.spacingLg),
          
          // Top Habits
          _buildSectionTitle('Top Performing Habits'),
          const SizedBox(height: AppConstants.spacingMd),
          habitsAsync.when(
            data: (result) => result.fold(
              (failure) => Text('Error: ${failure.userMessage}'),
              (habits) {
                if (habits.isEmpty) return const Text('No habits yet');
                
                // Sort by streak (simplified logic)
                final sortedHabits = List.of(habits)
                  ..sort((a, b) => b.currentStreak.compareTo(a.currentStreak));
                
                final topHabits = sortedHabits.take(3).toList();
                
                return Column(
                  children: topHabits.map((habit) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Text(
                          habit.icon,
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                habit.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '${habit.currentStreak} day streak',
                                style: const TextStyle(
                                  color: AppColors.streakFire,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.emoji_events,
                          color: topHabits.indexOf(habit) == 0 
                              ? Colors.amber 
                              : topHabits.indexOf(habit) == 1 
                                  ? Colors.grey 
                                  : Colors.brown,
                        ),
                      ],
                    ),
                  )).toList(),
                );
              },
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => const SizedBox(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: AppConstants.fontLg,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }
  
  Widget _buildSummaryCard(
    BuildContext context,
    WidgetRef ref,
    String title,
    IconData icon,
    Color color,
    AsyncValue asyncValue,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          asyncValue.when(
            data: (result) => result.fold(
              (failure) => const Text('--'),
              (data) => Text(
                '${data.length}',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            loading: () => const SizedBox(
              height: 20, 
              width: 20, 
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (_, __) => const Text('--'),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
