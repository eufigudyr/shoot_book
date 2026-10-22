import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class CalendarHeader extends StatelessWidget 
{
  const CalendarHeader({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Дата
            const Text(
              'Wednesday, October 14, 2026',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.textHeading,
              ),
            ),

            const SizedBox(width: 16),
            
            // Кнопка назад
            IconButton(
              onPressed: () {},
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
              onPressed: () {},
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

        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderUnfocused),
          ),

          child: Row(
            children: [
              _buildTab('Day', true),
              _buildTab('Month', false),
              _buildTab('Year', false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String text, bool isActive) 
  {
    return Container(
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
    );
  }
}