import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/task_entity.dart';
import '../providers/task_providers.dart';

class TaskFormScreen extends ConsumerStatefulWidget {
  final TaskEntity? task;
  
  const TaskFormScreen({super.key, this.task});

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  
  TaskPriority _priority = TaskPriority.medium;
  DateTime? _dueDate;
  bool _isRecurring = false;
  Color _selectedColor = AppColors.primary;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.task?.name ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    
    if (widget.task != null) {
      _priority = widget.task!.priority;
      _dueDate = widget.task!.dueDate;
      _isRecurring = widget.task!.isRecurring;
      _selectedColor = widget.task!.color;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.task != null;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Task' : 'New Task'),
        actions: [
          if (isEdit)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteTask,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            _buildNameField(),
            const SizedBox(height: AppConstants.spacingMd),
            _buildDescriptionField(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildPrioritySelector(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildDueDatePicker(),
            const SizedBox(height: AppConstants.spacingMd),
            _buildRecurringToggle(),
            const SizedBox(height: AppConstants.spacingXl),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: 'Task Name',
        hintText: 'e.g., Buy groceries',
        prefixIcon: Icon(Icons.check_circle_outline),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a task name';
        }
        return null;
      },
      textCapitalization: TextCapitalization.sentences,
    );
  }
  
  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: const InputDecoration(
        labelText: 'Description',
        hintText: 'Optional details',
        prefixIcon: Icon(Icons.description),
      ),
      maxLines: 3,
      textCapitalization: TextCapitalization.sentences,
    );
  }
  
  Widget _buildPrioritySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Priority',
          style: GoogleFonts.inter(
            fontSize: AppConstants.fontMd,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        SegmentedButton<TaskPriority>(
          segments: [
            ButtonSegment(
              value: TaskPriority.low,
              label: const Text('Low'),
              icon: Icon(Icons.flag_outlined, color: TaskPriority.low.color),
            ),
            ButtonSegment(
              value: TaskPriority.medium,
              label: const Text('Medium'),
              icon: Icon(Icons.flag, color: TaskPriority.medium.color),
            ),
            ButtonSegment(
              value: TaskPriority.high,
              label: const Text('High'),
              icon: Icon(Icons.flag, color: TaskPriority.high.color),
            ),
          ],
          selected: {_priority},
          onSelectionChanged: (Set<TaskPriority> newSelection) {
            setState(() {
              _priority = newSelection.first;
              _selectedColor = _priority.color;
            });
          },
        ),
      ],
    );
  }
  
  Widget _buildDueDatePicker() {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.calendar_today),
      ),
      title: const Text('Due Date'),
      subtitle: Text(
        _dueDate != null 
            ? DateFormat('EEE, MMM d, y').format(_dueDate!) 
            : 'No due date',
        style: TextStyle(
          color: _dueDate != null ? AppColors.primary : AppColors.textTertiary,
          fontWeight: _dueDate != null ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: _dueDate != null
          ? IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () => setState(() => _dueDate = null),
            )
          : const Icon(Icons.chevron_right),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _dueDate ?? DateTime.now(),
          firstDate: DateTime.now().subtract(const Duration(days: 365)),
          lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
        );
        if (date != null) {
          setState(() => _dueDate = date);
        }
      },
    );
  }
  
  Widget _buildRecurringToggle() {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Recurring Task'),
      subtitle: const Text('Repeat this task regularly'),
      value: _isRecurring,
      onChanged: (value) {
        setState(() => _isRecurring = value);
      },
      secondary: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.repeat),
      ),
    );
  }
  
  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _saveTask,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        backgroundColor: _selectedColor,
      ),
      child: _isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              widget.task != null ? AppStrings.save : AppStrings.create,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
    );
  }
  
  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      final task = TaskEntity(
        id: widget.task?.id ?? const Uuid().v4(),
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        priority: _priority,
        dueDate: _dueDate,
        isCompleted: widget.task?.isCompleted ?? false,
        completedAt: widget.task?.completedAt,
        color: _selectedColor,
        isRecurring: _isRecurring,
        recurrencePattern: _isRecurring ? 'daily' : null, // Simplified for now
        recurrenceDays: null,
        createdAt: widget.task?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        isArchived: widget.task?.isArchived ?? false,
      );
      
      final result = widget.task != null
          ? await ref.read(updateTaskUseCaseProvider).call(task)
          : await ref.read(createTaskUseCaseProvider).call(task);
      
      result.fold(
        (failure) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.userMessage)),
            );
          }
        },
        (_) {
          if (mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(widget.task != null
                    ? 'Task updated successfully'
                    : 'Task created successfully'),
              ),
            );
          }
        },
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
  
  Future<void> _deleteTask() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    
    if (confirmed == true && widget.task != null) {
      final result = await ref.read(deleteTaskUseCaseProvider).call(widget.task!.id);
      
      result.fold(
        (failure) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(failure.userMessage)),
            );
          }
        },
        (_) {
          if (mounted) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Task deleted successfully')),
            );
          }
        },
      );
    }
  }
}
