import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/habit_entity.dart';
import '../providers/habit_providers.dart';
import '../widgets/habit_card.dart';

class HabitListScreen extends ConsumerWidget {
  const HabitListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitsAsync = ref.watch(getHabitsUseCaseProvider).call();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navHabits),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () {},
          ),
        ],
      ),
      body: StreamBuilder(
        stream: habitsAsync,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: AppColors.error),
              ),
            );
          }
          
          final result = snapshot.data;
          
          return result?.fold(
            (failure) => Center(
              child: Text(
                failure.userMessage,
                style: const TextStyle(color: AppColors.error),
              ),
            ),
            (habits) {
              if (habits.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.track_changes,
                        size: 64,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.noHabits,
                        style: GoogleFonts.inter(
                          fontSize: AppConstants.fontLg,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.getStarted,
                        style: GoogleFonts.inter(
                          fontSize: AppConstants.fontSm,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                );
              }
              
              return ListView.builder(
                padding: const EdgeInsets.all(AppConstants.spacingMd),
                itemCount: habits.length,
                itemBuilder: (context, index) {
                  return HabitCard(habit: habits[index]);
                },
              );
            },
          ) ?? const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to create habit
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
