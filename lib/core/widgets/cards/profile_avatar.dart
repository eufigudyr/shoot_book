import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class ProfileAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final bool showEditIcon;

  const ProfileAvatar({
    super.key,
    required this.initials,
    this.size = 90.0,
    this.showEditIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Коло з ініціалами
        Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            initials,
            style: TextStyle(
              color: Colors.white, 
              fontSize: size * 0.35, 
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        
        // Іконка камери
        if (showEditIcon)
          Container(
            padding: EdgeInsets.all(size * 0.08),
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderUnfocused),
            ),
            child: Icon(
              Icons.camera_alt_outlined, 
              size: size * 0.2, 
              color: AppColors.primary,
            ),
          ),
      ],
    );
  }
}