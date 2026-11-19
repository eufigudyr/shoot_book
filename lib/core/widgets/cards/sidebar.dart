import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/widgets/brand/logo.dart';
import '../../../core/widgets/cards/user_profile_sidebar.dart';
import '../../../screens/home/home.dart'; 
import '../../../screens/profile/profile.dart'; 
import '../../../screens/props/props_screen.dart';
import '../../../screens/location/locations_screen.dart';
import '../../../screens/participants/participants_screen.dart';


// Бічна панель навігації
class AppSidebar extends StatelessWidget 
{
  // Яка вкладка зараз активна
  final int currentIndex; 

  const AppSidebar({super.key, this.currentIndex = 0});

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
                // Calendar (індекс 0)
                _buildSidebarItem(
                  context: context,
                  icon: Icons.calendar_today_outlined, 
                  title: 'Calendar', 
                  isActive: currentIndex == 0,
                  onTap: () {
                    if (currentIndex != 0) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const HomeScreen())
                      );
                    }
                  },
                ),
                
                // Props (індекс 1)
                _buildSidebarItem(
                  context: context,
                  icon: Icons.inventory_2_outlined, 
                  title: 'Props', 
                  isActive: currentIndex == 1,
                  onTap: () {
                    if (currentIndex != 1) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const PropsScreen())
                      );
                    }
                  },
                ),
                                
                // Locations (індекс 2)
                _buildSidebarItem(
                  context: context,
                  icon: Icons.location_on_outlined, 
                  title: 'Locations', 
                  isActive: currentIndex == 2,
                  onTap: () {
                    if (currentIndex != 2) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const LocationsScreen())
                      );
                    }
                  },
                ),
                
                // Participants (індекс 3)
                _buildSidebarItem(
                  context: context,
                  icon: Icons.group_outlined, 
                  title: 'Participants', 
                  isActive: currentIndex == 3,
                  onTap: () {
                    if (currentIndex != 3) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const ParticipantsScreen())
                      );
                    }
                  },
                ),
                
                // Profile (індекс 4)
                _buildSidebarItem(
                  context: context,
                  icon: Icons.manage_accounts_outlined, 
                  title: 'Profile', 
                  isActive: currentIndex == 4,
                  onTap: () {
                    if (currentIndex != 4) {
                      Navigator.pushReplacement(
                        context, 
                        MaterialPageRoute(builder: (context) => const ProfileScreen())
                      );
                    }
                  },
                ),
              ],
            ),
          ),
          const SidebarProfile(),
        ],
      ),
    );
  }

  // Cтворення пункту меню сайдбару
  Widget _buildSidebarItem({
    required BuildContext context,
    required IconData icon, 
    required String title, 
    required bool isActive,
    required VoidCallback onTap,
  }) 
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
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}