/// Validation utilities for user input
class Validators {
  Validators._();
  
  /// Validate habit/task name
  static String? validateName(String? value, {int maxLength = 50}) {
    if (value == null || value.trim().isEmpty) {
      return 'Name cannot be empty';
    }
    
    if (value.trim().length > maxLength) {
      return 'Name must be less than $maxLength characters';
    }
    
    return null;
  }
  
  /// Validate description
  static String? validateDescription(String? value, {int maxLength = 200}) {
    if (value != null && value.trim().length > maxLength) {
      return 'Description must be less than $maxLength characters';
    }
    
    return null;
  }
  
  /// Validate goal value (must be positive integer)
  static String? validateGoal(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Goal cannot be empty';
    }
    
    final goal = int.tryParse(value);
    if (goal == null) {
      return 'Goal must be a number';
    }
    
    if (goal <= 0) {
      return 'Goal must be greater than 0';
    }
    
    if (goal > 100) {
      return 'Goal must be less than or equal to 100';
    }
    
    return null;
  }
  
  /// Validate frequency selection
  static String? validateFrequency(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please select a frequency';
    }
    
    return null;
  }
  
  /// Validate selected days (for custom frequency)
  static String? validateSelectedDays(List<int>? days) {
    if (days == null || days.isEmpty) {
      return 'Please select at least one day';
    }
    
    return null;
  }
  
  /// Validate color selection
  static String? validateColor(int? color) {
    if (color == null) {
      return 'Please select a color';
    }
    
    return null;
  }
  
  /// Validate date (must not be in the past for tasks)
  static String? validateDueDate(DateTime? date, {bool allowPast = false}) {
    if (date == null) {
      return 'Please select a due date';
    }
    
    if (!allowPast && date.isBefore(DateTime.now())) {
      return 'Due date cannot be in the past';
    }
    
    return null;
  }
  
  /// Validate time
  static String? validateTime(TimeOfDay? time) {
    if (time == null) {
      return 'Please select a time';
    }
    
    return null;
  }
  
  /// Validate priority
  static String? validatePriority(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please select a priority';
    }
    
    const validPriorities = ['low', 'medium', 'high'];
    if (!validPriorities.contains(value.toLowerCase())) {
      return 'Invalid priority value';
    }
    
    return null;
  }
}
