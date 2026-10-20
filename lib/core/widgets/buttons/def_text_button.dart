import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Текстова кнопка ("Forgot Password?", "Sign Up")
class DefTextButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;
  final FontWeight weight;
  final double fontSize;

  const DefTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.weight = FontWeight.w600,
    this.fontSize = 14.0,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary, 
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.primary,
          fontSize: fontSize,
          fontWeight: weight,
        ),
      ),
    );
  }
}