import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';


class QuantityInput extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;

  const QuantityInput({
    super.key,
    required this.quantity,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quantity',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textMain,
          ),
        ),
        const SizedBox(height: 8),
        
        Row(
          children: [
            _buildCircleButton(Icons.remove, () {
              if (quantity > 1) onChanged(quantity - 1);
            }),
            const SizedBox(width: 16),
            Container(
              width: 60,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderUnfocused),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                quantity.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textHeading,
                ),
              ),
            ),
            const SizedBox(width: 16),
            _buildCircleButton(Icons.add, () => onChanged(quantity + 1)),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCircleButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }
}

