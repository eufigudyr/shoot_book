import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/cards/profile_avatar.dart';
import '../../core/widgets/buttons/cancel_button.dart';
import '../../core/widgets/buttons/save_button.dart';
import '../../core/widgets/cards/sidebar.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          const AppSidebar(currentIndex: 4),
          Expanded(
            child: Center(
              child: Container(
                width: 450,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textHeading.withValues(alpha: 0.05),
                      blurRadius: 28,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const ProfileAvatar(
                      initials: 'JS', 
                      showEditIcon: true,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Remove photo', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    ),
                    const SizedBox(height: 16),

                    const Center(
                      child: Text(
                        'Personal details',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textHeading),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    DefLabeledField(
                      label: 'Name', 
                      hintText: 'Julia Studio',
                    ),
                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppCancelButton(
                          onPressed: () => Navigator.pop(context),
                        ),
                        AppSaveButton(
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}