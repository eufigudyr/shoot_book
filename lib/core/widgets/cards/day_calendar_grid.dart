import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Сітка календаря для перегляду дня
class DayCalendarGrid extends StatefulWidget {
  const DayCalendarGrid({super.key});

  @override
  State<DayCalendarGrid> createState() => _DayCalendarGridState();
}

class _DayCalendarGridState extends State<DayCalendarGrid> {
  // Контролер для керування прокруткою
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true, 
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [
              for (int i = 0; i < 24; i++)
                _buildHourRow(i),
            ],
          ),
        ),
      ),
    );
  }

  // Година + лінія
  Widget _buildHourRow(int hourIndex) {
    final String hour = '${hourIndex.toString().padLeft(2, '0')}:00';

    return SizedBox(
      height: 48,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Час
          SizedBox(
            width: 70,
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                hour,
                style: const TextStyle(
                  color: AppColors.hintText,
                  fontSize: 12,
                ),
              ),
            ),
          ),

          // Лінія
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8, right: 32),
              child: Container(
                height: 0.3,
                color: AppColors.borderUnfocused,
              ),
            ),
          ),
        ],
      ),
    );
  }
}