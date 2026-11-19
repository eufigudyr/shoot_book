import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../enums/calendar_view_mode.dart';

class CalendarHeader extends StatelessWidget {
  final CalendarViewMode viewMode;
  final DateTime selectedDate;
  final ValueChanged<CalendarViewMode> onModeChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const CalendarHeader({
    super.key,
    required this.viewMode,
    required this.selectedDate,
    required this.onModeChanged,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Заголовок з датою/періодом
            Text(
              _titleFor(viewMode, selectedDate),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.textHeading,
              ),
            ),

            const SizedBox(width: 16),

            // Кнопка назад
            IconButton(
              onPressed: onPrevious,
              icon: const Icon(Icons.chevron_left, color: AppColors.textHeading),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: AppColors.borderUnfocused),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Кнопка вперед
            IconButton(
              onPressed: onNext,
              icon: const Icon(Icons.chevron_right, color: AppColors.textHeading),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: AppColors.borderUnfocused),
                ),
              ),
            ),
          ],
        ),

        // Перемикач Day / Month / Year
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderUnfocused),
          ),
          child: Row(
            children: [
              _buildTab('Day', CalendarViewMode.day),
              _buildTab('Month', CalendarViewMode.month),
              _buildTab('Year', CalendarViewMode.year),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String text, CalendarViewMode mode) {
    final isActive = mode == viewMode;
    return GestureDetector(
      onTap: () => onModeChanged(mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.textHeading,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // Форматування заголовка залежно від режиму
  String _titleFor(CalendarViewMode mode, DateTime date) {
    switch (mode) {
      case CalendarViewMode.day:
        return _formatDay(date);
      case CalendarViewMode.month:
        return _formatMonth(date);
      case CalendarViewMode.year:
        return '${date.year}';
    }
  }

  String _formatDay(DateTime date) {
    const weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday',
    ];
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final weekday = weekdays[date.weekday - 1];
    final month = months[date.month - 1];
    return '$weekday, $month ${date.day}, ${date.year}';
  }

  String _formatMonth(DateTime date) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}