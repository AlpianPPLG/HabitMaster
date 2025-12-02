import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';

class StreakCalendar extends StatelessWidget {
  final List<DateTime> completionDates;
  final Color color;
  
  const StreakCalendar({
    super.key,
    required this.completionDates,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final firstDay = DateTime(now.year - 1, now.month, 1);
    final lastDay = DateTime(now.year + 1, now.month + 1, 0);
    
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: TableCalendar(
        firstDay: firstDay,
        lastDay: lastDay,
        focusedDay: now,
        calendarFormat: CalendarFormat.month,
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          titleTextStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          todayTextStyle: const TextStyle(color: AppColors.textPrimary),
          selectedDecoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          markerDecoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        selectedDayPredicate: (day) {
          return completionDates.any((d) => isSameDay(d, day));
        },
        enabledDayPredicate: (day) => day.isBefore(now) || isSameDay(day, now),
      ),
    );
  }
}
