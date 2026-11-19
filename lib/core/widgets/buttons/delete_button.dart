import 'package:flutter/material.dart';

class AppDeleteButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const AppDeleteButton({
    super.key,
    required this.onPressed,
    this.text = 'Delete',
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.redAccent,
        side: const BorderSide(color: Colors.redAccent),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text),
    );
  }
}