import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class AppSaveChangesButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const AppSaveChangesButton({
    super.key,
    required this.onPressed,
    this.text = 'Save Changes',
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text),
    );
  }
}