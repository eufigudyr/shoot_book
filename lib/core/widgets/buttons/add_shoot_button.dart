import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

// Додавання зйомки
class AddShootButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AddShootButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) 
  {
    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      icon: const Icon(Icons.add_circle_outline, size: 20),
      label: const Text(
        'Add Shoot',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}