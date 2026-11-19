import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class MonthCalendarGrid extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDaySelected;

  const MonthCalendarGrid({
    super.key,
    required this.selectedDate,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Перший день поточного місяця
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    // Останній день поточного місяця (день 0 наступного місяця = останній день поточного)
    final lastDayOfMonth = DateTime(selectedDate.year, selectedDate.month + 1, 0);
    
    // День тижня, з якого починається місяць (1 = Понеділок, 7 = Неділя)
    final startWeekday = firstDayOfMonth.weekday;

    // Кількість днів у поточному місяці
    final daysInMonth = lastDayOfMonth.day;

    // Загальна кількість клітинок для відображення
    final totalDays = daysInMonth + (startWeekday - 1);
    final totalCells = totalDays <= 35 ? 35 : 42;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),
      child: Column(
        children: [
          // Заголовки днів тижня
          _buildWeekdayHeader(),
          
          // Сітка днів
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1.2, 
              ),
              itemCount: totalCells,
              itemBuilder: (context, index) {
                
                // Відраховуємо зміщення від першого дня місяця
                final offset = index - (startWeekday - 1);
                
                // автоматично обробка від'ємних значень (перейде в попередній місяць)
                // та значенб більших за daysInMonth (перейде в наступний)
                final cellDate = DateTime(
                  selectedDate.year, 
                  selectedDate.month, 
                  offset + 1
                );

                final isCurrentMonth = cellDate.month == selectedDate.month;
                
                final isSelected = cellDate.year == selectedDate.year &&
                    cellDate.month == selectedDate.month &&
                    cellDate.day == selectedDate.day;
                final isToday = _isToday(cellDate);

                return _buildDayCell(
                  context, 
                  cellDate, 
                  isSelected, 
                  isToday, 
                  isCurrentMonth,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekdayHeader() {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return Padding(
     padding: const EdgeInsets.fromLTRB(8.0, 32.0, 8.0, 0.0),
      child: Row(
        children: weekdays.map((day) {
          return Expanded(
            child: Center(
              child: Text(  
                day,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textMain,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDayCell(
    BuildContext context,
    DateTime date,
    bool isSelected,
    bool isToday,
    bool isCurrentMonth,
  ) 
  {
    final textColor = isCurrentMonth
        ? AppColors.textHeading
        : AppColors.hintText;

    return GestureDetector(
      onTap: () => onDaySelected(date),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.background : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: AppColors.primary.withValues(alpha: 0.3)) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              date.day.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: (isSelected || isToday) ? FontWeight.bold : FontWeight.w600,
                color: textColor,
              ),
            ),
            
          ],
        ),
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}