import 'package:flutter/material.dart';
import '../../theme/colors.dart';

// Поле вводу разом із текстовим підписом над ним
class DefLabeledField extends StatelessWidget {

  final String label;
  final String hintText;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const DefLabeledField({
    super.key,
    required this.label,
    required this.hintText,
    this.obscureText = false,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Вирівнюємо підпис по лівому краю
        children: [
          // Текстовий підпис
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600, 
              color: AppColors.textMain, 
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          
          // Саме поле вводу
          Theme(
            data: Theme.of(context).copyWith(
              hoverColor: Colors.transparent,
            ),
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              style: const TextStyle(color: AppColors.textMain), 
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: AppColors.hintText),
                
                filled: true,
                fillColor: AppColors.surface,
                
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderUnfocused),
                ),
                
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primary, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}