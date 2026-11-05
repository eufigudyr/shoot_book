import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class ProfileAvatar extends StatelessWidget {
  final String name;
  final String? photoUrl;
  final double size;
  final bool showEditIcon;

  const ProfileAvatar({
    super.key,
    required this.name,
    this.photoUrl,
    this.size = 90.0,
    this.showEditIcon = false
  });

  String _getInitials(String name) 
  {
    if (name.trim().isEmpty) return '?';
    List<String> words = name.trim().split(' ');

    if (words.length >= 2) 
    {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    return name.substring(0, 1).toUpperCase();
  }

  @override
  Widget build(BuildContext context) 
  {
    final bool hasPhoto = photoUrl != null && 
                      photoUrl!.isNotEmpty && 
                      !photoUrl!.contains('1x1.png');

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Коло
        Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          
          child: ClipOval(
            child: hasPhoto ? Image.network(
                    photoUrl!,
                    key: ValueKey(photoUrl),
                    width: size,
                    height: size,
                    fit: BoxFit.cover,
  
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          _getInitials(name),
                          style: TextStyle(
                            color: Colors.white, 
                            fontSize: size * 0.35, 
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    },
                  )

                : Center(
                    child: Text(
                      _getInitials(name),
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: size * 0.35, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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