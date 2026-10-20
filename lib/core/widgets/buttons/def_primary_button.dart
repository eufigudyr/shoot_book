import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Головна кнопка (Увійти, Зберегти)
class DefPrimaryButton extends StatelessWidget 
{
  // Текст на кнопці
  final String text;
  // Функція, яка викликається при натисканні
  final VoidCallback onPressed;

  // Конструктор
  const DefPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) 
  {
    // SizedBox - кнопка розтягується на всю ширину
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.surface,
          elevation: 0, // Без тіні
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}