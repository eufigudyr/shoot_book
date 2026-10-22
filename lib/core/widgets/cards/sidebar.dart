import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/widgets/brand/logo.dart';
import '../../../core/widgets/cards/user_profile_sidebar.dart';

// Бічна панель навігації
class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.surface,
      child: Column(
        children: [
          
          // Верхня частина з лого
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24.0, horizontal: 24.0),
            child: Align(
              alignment: Alignment.centerLeft, 
              child: Logo(),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Меню
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                _buildSidebarItem(Icons.calendar_today_outlined, 'Calendar', true),
                _buildSidebarItem(Icons.inventory_2_outlined, 'Props', false),
                _buildSidebarItem(Icons.location_on_outlined, 'Locations', false),
                _buildSidebarItem(Icons.group_outlined, 'Participants', false),
                _buildSidebarItem(Icons.manage_accounts_outlined, 'Profile', false),
              ],
            ),
          ),
          const SidebarProfile(),
        ],
      ),
    );
  }

  // Cтворення пункту меню сайдбару
  Widget _buildSidebarItem(IconData icon, String title, bool isActive) 
  {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          leading: Icon(
            icon,
            color: isActive ? Colors.white : AppColors.textMain,
          ),
          title: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.white : AppColors.textMain,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          onTap: () {},
        ),
      ),
    );
  }
}