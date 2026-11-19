import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class DefLabeledField extends StatelessWidget {
  final String label;
  final String hintText;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;

  const DefLabeledField({
    super.key,
    required this.label,
    required this.hintText,
    this.obscureText = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textMain, fontSize: 14)),
          const SizedBox(height: 8),
          Theme(
            data: Theme.of(context).copyWith(hoverColor: Colors.transparent),

            child: TextFormField( 
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              validator: validator, 
              maxLines: maxLines,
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
                
                errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}