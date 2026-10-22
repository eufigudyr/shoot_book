import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Сітка календаря для перегляду дня
class DayCalendarGrid extends StatelessWidget 
{
  const DayCalendarGrid({super.key});

  @override
  Widget build(BuildContext context) 
  {
    // Список годин для відображення
    final List<String> hours = [
      '08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00',
      '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00'
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),

      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            for (String hour in hours)
              _buildHourRow(hour),
          ],
        ),
      ),
    );
  }

  // Година + лінія
  Widget _buildHourRow(String hour) 
  {
    // SizedBox, для фікс висоти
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
              padding: const EdgeInsets.only(top: 8, right: 24),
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