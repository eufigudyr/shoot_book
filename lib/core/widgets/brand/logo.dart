import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Універсальний віджет логотипу ShootBook
class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //Лого
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.photo_camera_outlined, 
            color: Colors.white, 
            size: 22,
          ),
        ),
        
        const SizedBox(width: 8),
        
        // Текст
        const Text(
          'ShootBook',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: AppColors.textHeading,
          ),
        ),
      ],
    );
  }
}