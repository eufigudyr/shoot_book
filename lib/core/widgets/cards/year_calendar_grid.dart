
import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/models/shoot_model.dart';

class YearCalendarGrid extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onMonthSelected;
  final List<ShootModel> shoots;

  const YearCalendarGrid({
    super.key,
    required this.selectedDate,
    required this.onMonthSelected,
    required this.shoots,
  });

  @override
  Widget build(BuildContext context) {
    final months = List.generate(12, (index) {
      return DateTime(selectedDate.year, index + 1, 1);
    });

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),

      padding: const EdgeInsets.all(24),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.25,
        ),

        itemCount: months.length,
        itemBuilder: (context, index) {
          final monthDate = months[index];

          final isSelected = monthDate.year == selectedDate.year &&
              monthDate.month == selectedDate.month;

          return _MonthMiniCard(
            date: monthDate,
            isSelected: isSelected,
            shoots: shoots,
            onTap: () => onMonthSelected(monthDate),
          );
        },
      ),
    );
  }
}

class _MonthMiniCard extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final VoidCallback onTap;
  final List<ShootModel> shoots;

  const _MonthMiniCard({
    required this.date,
    required this.isSelected,
    required this.onTap,
    required this.shoots,
  });

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(date.year, date.month, 1);
    final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
    final startWeekday = firstDay.weekday;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.background : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppColors.primary.withValues(alpha: 0.3))
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Назва місяця
            Text(
              _getMonthName(date.month),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.textHeading,
              ),
            ),

            const SizedBox(height: 8),

            // Сітка днів
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                // Рядок з днями тижня
                TableRow(
                  children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((d) {
                    return Center(
                      child: Text(
                        d,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.hintText,
                        ),
                      ),
                    );
                  }).toList(),
                ),

                // Рядки з числами
                ...List.generate(6, (weekIndex) {
                  return TableRow(
                    children: List.generate(7, (dayIndex) {
                      final index = weekIndex * 7 + dayIndex;
                      final dayNumber = index - (startWeekday - 1) + 1;

                      if (dayNumber < 1 || dayNumber > daysInMonth) {
                        return const SizedBox(height: 24);
                      }

                      final currentDate = DateTime(
                        date.year,
                        date.month,
                        dayNumber,
                      );

                      final isToday = _isToday(currentDate);

                      // Перевіряємо чи є фотосесії в цей день
                      final hasShoots = shoots.any((shoot) {
                        return _isSameDay(shoot.date, currentDate);
                      });

                      return Container(
                        height: 24,
                        alignment: Alignment.center,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: isToday
                                    ? AppColors.primary
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                dayNumber.toString(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: isToday
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  color: isToday
                                      ? Colors.white
                                      : AppColors.textHeading,
                                ),
                              ),
                            ),

                            // Позначка запланованої фотосесії
                            if (hasShoots)
                              Positioned(
                                right: -2,
                                top: 0,
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    }),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return months[month - 1];
  }

  // Перевірка чи однакові дати
  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();

    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
