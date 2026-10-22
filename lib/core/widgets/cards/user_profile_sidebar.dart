import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

// Віджет профілю користувача внизу сайдбару
class SidebarProfile extends StatelessWidget 
{
  const SidebarProfile({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Container(
      margin: const EdgeInsets.all(24.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.background, 
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          
          // Аватарка
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'JS',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          
          // Ім'я
          const Text(
            'Julia Studio',
            style: TextStyle(
              color: AppColors.textMain,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}