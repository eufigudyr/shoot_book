import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class RoleDropdownField extends StatelessWidget {
  final String? value;
  final List<String> items;
  final String hintText;
  final ValueChanged<String?> onChanged;
  final String label;

  const RoleDropdownField({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.hintText = 'Select role',
    this.label = 'Role',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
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
          
          LayoutBuilder(
            builder: (context, constraints) {
              return DropdownMenu<String>(
                width: constraints.maxWidth,
                menuHeight: 200,
                initialSelection: value,
                hintText: hintText,
                onSelected: onChanged,

                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.borderUnfocused),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.borderUnfocused),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primary, width: 2),
                  ),
                  hintStyle: const TextStyle(color: AppColors.hintText),
                ),
                
                textStyle: const TextStyle(color: AppColors.textMain),
                
                menuStyle: MenuStyle(
                  backgroundColor: WidgetStateProperty.all(AppColors.surface),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  fixedSize: WidgetStateProperty.all(
                    Size(constraints.maxWidth, 200),
                  ),
                ),
                
                dropdownMenuEntries: items.map((String item) {
                  return DropdownMenuEntry<String>(
                    value: item,
                    label: item,
                    style: ButtonStyle(
                      textStyle: WidgetStateProperty.all(
                        const TextStyle(color: AppColors.textMain),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}