import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/habit_entity.dart';

class HabitDetailScreen extends ConsumerWidget {
  final HabitEntity habit;
  
  const HabitDetailScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(habit.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigate to edit
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Habit Details - Coming Soon'),
      ),
    );
  }
}
