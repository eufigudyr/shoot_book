import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class AvatarPicker extends StatelessWidget {

  final List<String> avatarUrls = const [
    'https://i.pravatar.cc/150?img=10',
    'https://i.pravatar.cc/150?img=15',
    'https://i.pravatar.cc/150?img=8',
    'https://i.pravatar.cc/150?img=11',
    'https://i.pravatar.cc/150?img=20',
    'https://i.pravatar.cc/150?img=21',
  ];

  const AvatarPicker({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        
        children: [
          const Text(
            'Оберіть фото профілю',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textHeading),
          ),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: avatarUrls.length,
            itemBuilder: (context, index) 
            {
              return GestureDetector(
                onTap: () 
                {
                  Navigator.pop(context, avatarUrls[index]);
                },

                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(avatarUrls[index]),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}