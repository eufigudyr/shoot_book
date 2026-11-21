
import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class AddEntityButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final List<String> selectedItems;

  const AddEntityButton({
    super.key,
    required this.label,
    required this.onTap,
    this.selectedItems = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.textMain,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 8),

        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.add,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  selectedItems.isEmpty
                      ? 'Add'
                      : '${selectedItems.length} selected',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),

        if (selectedItems.isNotEmpty) ...[
          const SizedBox(height: 8),

          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: selectedItems.map((item) {
              return Chip(
                label: Text(
                  item,
                  style: const TextStyle(fontSize: 11),
                ),
                backgroundColor: AppColors.primary.withValues(
                  alpha: 0.1,
                ),
                side: BorderSide.none,
                visualDensity: VisualDensity.compact,
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}
