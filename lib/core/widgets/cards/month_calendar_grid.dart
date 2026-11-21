import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/models/shoot_model.dart';

class MonthCalendarGrid extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDaySelected;
  final List<ShootModel> shoots;
  final ValueChanged<ShootModel> onShootTap;

  const MonthCalendarGrid({
    super.key,
    required this.selectedDate,
    required this.onDaySelected,
    required this.shoots,
    required this.onShootTap,
  });

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final lastDayOfMonth = DateTime(selectedDate.year, selectedDate.month + 1, 0);

    final startWeekday = firstDayOfMonth.weekday;
    final daysInMonth = lastDayOfMonth.day;

    final totalDays = daysInMonth + (startWeekday - 1);
    final totalCells = totalDays <= 35 ? 35 : 42;
    final weekCount = totalCells ~/ 7;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),
      child: Column(
        children: [
          _buildWeekdayHeader(),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const padding = 8.0;

                final cellWidth =
                    (constraints.maxWidth - padding * 2) / 7;

                final cellHeight =
                    (constraints.maxHeight - padding * 2) / weekCount;

                return GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(padding),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: cellWidth / cellHeight,
                  ),
                  itemCount: totalCells,
                  itemBuilder: (context, index) {
                    final offset = index - (startWeekday - 1);

                    final cellDate = DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      offset + 1,
                    );

                    final isCurrentMonth =
                        cellDate.month == selectedDate.month;

                    final isSelected =
                        cellDate.year == selectedDate.year &&
                        cellDate.month == selectedDate.month &&
                        cellDate.day == selectedDate.day;

                    final isToday = _isToday(cellDate);

                    final dayShoots = shoots.where((shoot) {
                      return _isSameDay(shoot.date, cellDate);
                    }).toList();

                    return _buildDayCell(
                      context,
                      cellDate,
                      isSelected,
                      isToday,
                      isCurrentMonth,
                      dayShoots,
                    );
                  },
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
    List<ShootModel> dayShoots,
  ) {
    final textColor = isCurrentMonth
        ? AppColors.textHeading
        : AppColors.hintText;

    return GestureDetector(
      onTap: () => onDaySelected(date),
      child: Container(
        margin: const EdgeInsets.all(2),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.background : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: AppColors.primary.withValues(alpha: 0.3))
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              date.day.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: (isSelected || isToday)
                    ? FontWeight.bold
                    : FontWeight.w600,
                color: textColor,
              ),
            ),

            const SizedBox(height: 2),

            ...dayShoots.take(2).map((shoot) {
              return GestureDetector(
                onTap: () => onShootTap(shoot),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 2),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 3,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    shoot.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              );
            }),

            if (dayShoots.length > 2)
              Text(
                '+${dayShoots.length - 2} more',
                style: const TextStyle(
                  fontSize: 9,
                  color: AppColors.hintText,
                ),
              ),
          ],
        ),
      ),
    );
  }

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