import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/animations.dart';
import '../../../../core/theme/empty_state.dart';
import '../providers/task_providers.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';

class TaskListScreen extends ConsumerStatefulWidget {
  const TaskListScreen({super.key});

  @override
  ConsumerState<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends ConsumerState<TaskListScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.navTasks),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTaskList(isActive: true),
          _buildTaskList(isActive: false),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TaskFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
  
  Widget _buildTaskList({required bool isActive}) {
    final tasksAsync = ref.watch(getTasksUseCaseProvider(completed: !isActive));
    
    return tasksAsync.when(
      data: (result) => result.fold(
        (failure) => Center(child: Text(failure.userMessage)),
        (tasks) {
          if (tasks.isEmpty) {
            return EmptyState(
              message: isActive ? 'No active tasks' : 'No completed tasks',
              subMessage: isActive ? 'Tap + to create a task' : 'Complete tasks to see them here',
              icon: isActive ? Icons.check_circle_outline : Icons.done_all,
            );
          }
          
          return ListView.builder(
            padding: const EdgeInsets.all(AppConstants.spacingMd),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return FadeInSlide(
                index: index,
                child: TaskCard(task: tasks[index]),
              );
            },
          );
        },
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }
}
