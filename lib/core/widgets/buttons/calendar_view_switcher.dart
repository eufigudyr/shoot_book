
import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../enums/calendar_view_mode.dart';


class CalendarViewSwitcher extends StatelessWidget {
  final CalendarViewMode value;
  final ValueChanged<CalendarViewMode> onChanged;

  const CalendarViewSwitcher({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final modes = CalendarViewMode.values;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderUnfocused),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: modes.map((mode) {
          final isSelected = mode == value;
          return _SwitcherButton(
            label: _labelFor(mode),
            isSelected: isSelected,
            onTap: () => onChanged(mode),
          );
        }).toList(),
      ),
    );
  }

  String _labelFor(CalendarViewMode mode) {
    switch (mode) {
      case CalendarViewMode.day:
        return 'Day';
      case CalendarViewMode.month:
        return 'Month';
      case CalendarViewMode.year:
        return 'Year';
    }
  }
}

class _SwitcherButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SwitcherButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.surface : AppColors.textGrey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}