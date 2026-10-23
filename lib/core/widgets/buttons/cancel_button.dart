import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class AppCancelButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const AppCancelButton({
    super.key,
    required this.onPressed,
    this.text = 'Cancel',
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text),
    );
  }
}