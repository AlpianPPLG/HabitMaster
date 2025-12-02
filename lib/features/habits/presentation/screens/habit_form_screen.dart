import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/util/validators.dart';
import '../../domain/entities/habit_entity.dart';
import '../providers/habit_providers.dart';

class HabitFormScreen extends ConsumerStatefulWidget {
  final HabitEntity? habit; // null for create, non-null for edit
  
  const HabitFormScreen({super.key, this.habit});

  @override
  ConsumerState<HabitFormScreen> createState() => _HabitFormScreenState();
}

class _HabitFormScreenState extends ConsumerState<HabitFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _goalController;
  
  HabitFrequency _frequency = HabitFrequency.daily;
  List<int> _selectedDays = [1, 2, 3, 4, 5, 6, 7]; // All days by default
  Color _selectedColor = AppColors.primary;
  String _selectedIcon = '🎯';
  bool _hasReminder = false;
  TimeOfDay? _reminderTime;
  bool _isLoading = false;
  
  final List<Color> _availableColors = [
    AppColors.primary,
    AppColors.secondary,
    AppColors.accent,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.pink,
  ];
  
  final List<String> _availableIcons = [
    '🎯', '💪', '📚', '🏃', '🧘', '💧', '🍎', '😴', '✍️', '🎨',
    '🎵', '🎮', '📱', '💻', '🏋️', '🚴', '🏊', '⚽', '🎾', '🏀',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.habit?.name ?? '');
    _descriptionController = TextEditingController(text: widget.habit?.description ?? '');
    _goalController = TextEditingController(text: widget.habit?.goalCount.toString() ?? '1');
    
    if (widget.habit != null) {
      _frequency = widget.habit!.frequency;
      _selectedDays = widget.habit!.targetDays;
      _selectedColor = widget.habit!.color;
      _selectedIcon = widget.habit!.icon;
      _hasReminder = widget.habit!.hasReminder;
      _reminderTime = widget.habit!.reminderTime;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.habit != null;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? AppStrings.editHabit : AppStrings.createHabit),
        actions: [
          if (isEdit)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteHabit,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.spacingMd),
          children: [
            _buildIconColorPicker(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildNameField(),
            const SizedBox(height: AppConstants.spacingMd),
            _buildDescriptionField(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildFrequencySelector(),
            const SizedBox(height: AppConstants.spacingMd),
            if (_frequency != HabitFrequency.daily) _buildDaySelector(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildGoalField(),
            const SizedBox(height: AppConstants.spacingLg),
            _buildReminderToggle(),
            if (_hasReminder) ...[
              const SizedBox(height: AppConstants.spacingMd),
              _buildReminderTimePicker(),
            ],
            const SizedBox(height: AppConstants.spacingXl),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildIconColorPicker() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Icon & Color',
            style: GoogleFonts.inter(
              fontSize: AppConstants.fontMd,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppConstants.spacingMd),
          // Icon picker
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _availableIcons.length,
              itemBuilder: (context, index) {
                final icon = _availableIcons[index];
                final isSelected = icon == _selectedIcon;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = icon),
                  child: Container(
                    width: 50,
                    height: 50,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? _selectedColor.withOpacity(0.2) : AppColors.background,
                      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                      border: Border.all(
                        color: isSelected ? _selectedColor : AppColors.border,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(icon, style: const TextStyle(fontSize: 24)),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppConstants.spacingMd),
          // Color picker
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _availableColors.length,
              itemBuilder: (context, index) {
                final color = _availableColors[index];
                final isSelected = color == _selectedColor;
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = color),
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? AppColors.textPrimary : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: AppStrings.habitName,
        hintText: 'e.g., Morning Exercise',
        prefixIcon: const Icon(Icons.label),
      ),
      validator: Validators.validateHabitName,
      textCapitalization: TextCapitalization.sentences,
    );
  }
  
  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: InputDecoration(
        labelText: AppStrings.description,
        hintText: 'Optional description',
        prefixIcon: const Icon(Icons.description),
      ),
      maxLines: 3,
      textCapitalization: TextCapitalization.sentences,
    );
  }
  
  Widget _buildFrequencySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Frequency',
          style: GoogleFonts.inter(
            fontSize: AppConstants.fontMd,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        SegmentedButton<HabitFrequency>(
          segments: const [
            ButtonSegment(
              value: HabitFrequency.daily,
              label: Text('Daily'),
              icon: Icon(Icons.today),
            ),
            ButtonSegment(
              value: HabitFrequency.weekly,
              label: Text('Weekly'),
              icon: Icon(Icons.calendar_view_week),
            ),
            ButtonSegment(
              value: HabitFrequency.custom,
              label: Text('Custom'),
              icon: Icon(Icons.tune),
            ),
          ],
          selected: {_frequency},
          onSelectionChanged: (Set<HabitFrequency> newSelection) {
            setState(() {
              _frequency = newSelection.first;
              if (_frequency == HabitFrequency.daily) {
                _selectedDays = [1, 2, 3, 4, 5, 6, 7];
              } else if (_frequency == HabitFrequency.weekly) {
                _selectedDays = [1]; // Monday by default
              }
            });
          },
        ),
      ],
    );
  }
  
  Widget _buildDaySelector() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Days',
          style: GoogleFonts.inter(
            fontSize: AppConstants.fontMd,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingSm),
        Wrap(
          spacing: 8,
          children: List.generate(7, (index) {
            final dayNumber = index + 1;
            final isSelected = _selectedDays.contains(dayNumber);
            return FilterChip(
              label: Text(days[index]),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedDays.add(dayNumber);
                  } else {
                    _selectedDays.remove(dayNumber);
                  }
                  _selectedDays.sort();
                });
              },
              selectedColor: _selectedColor.withOpacity(0.3),
              checkmarkColor: _selectedColor,
            );
          }),
        ),
      ],
    );
  }
  
  Widget _buildGoalField() {
    return TextFormField(
      controller: _goalController,
      decoration: const InputDecoration(
        labelText: 'Daily Goal',
        hintText: '1',
        prefixIcon: Icon(Icons.flag),
        suffixText: 'times',
      ),
      keyboardType: TextInputType.number,
      validator: Validators.validateGoal,
    );
  }
  
  Widget _buildReminderToggle() {
    return SwitchListTile(
      title: const Text('Set Reminder'),
      subtitle: Text(_hasReminder && _reminderTime != null
          ? 'Daily at ${_reminderTime!.format(context)}'
          : 'No reminder set'),
      value: _hasReminder,
      onChanged: (value) {
        setState(() {
          _hasReminder = value;
          if (value && _reminderTime == null) {
            _reminderTime = const TimeOfDay(hour: 9, minute: 0);
          }
        });
      },
      secondary: const Icon(Icons.notifications),
    );
  }
  
  Widget _buildReminderTimePicker() {
    return ListTile(
      leading: const Icon(Icons.access_time),
      title: const Text('Reminder Time'),
      trailing: Text(
        _reminderTime?.format(context) ?? '09:00',
        style: GoogleFonts.inter(
          fontSize: AppConstants.fontMd,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: _reminderTime ?? const TimeOfDay(hour: 9, minute: 0),
        );
        if (time != null) {
          setState(() => _reminderTime = time);
        }
      },
    );
  }
  
  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _saveHabit,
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
              widget.habit != null ? AppStrings.save : AppStrings.create,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
    );
  }
  
  Future<void> _saveHabit() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one day')),
      );
      return;
    }
    
    setState(() => _isLoading = true);
    
    try {
      final habit = HabitEntity(
        id: widget.habit?.id ?? const Uuid().v4(),
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        color: _selectedColor,
        icon: _selectedIcon,
        frequency: _frequency,
        targetDays: _selectedDays,
        goalCount: int.parse(_goalController.text),
        hasReminder: _hasReminder,
        reminderTime: _hasReminder ? _reminderTime : null,
        createdAt: widget.habit?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
        isArchived: widget.habit?.isArchived ?? false,
        currentStreak: widget.habit?.currentStreak ?? 0,
        longestStreak: widget.habit?.longestStreak ?? 0,
        totalCompletions: widget.habit?.totalCompletions ?? 0,
      );
      
      final result = widget.habit != null
          ? await ref.read(updateHabitUseCaseProvider).call(habit)
          : await ref.read(createHabitUseCaseProvider).call(habit);
      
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
                content: Text(widget.habit != null
                    ? 'Habit updated successfully'
                    : 'Habit created successfully'),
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
  
  Future<void> _deleteHabit() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Habit'),
        content: const Text('Are you sure you want to delete this habit? This action cannot be undone.'),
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
    
    if (confirmed == true && widget.habit != null) {
      final result = await ref.read(deleteHabitUseCaseProvider).call(widget.habit!.id);
      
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
              const SnackBar(content: Text('Habit deleted successfully')),
            );
          }
        },
      );
    }
  }
}
