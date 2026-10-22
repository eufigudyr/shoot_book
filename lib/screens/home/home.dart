import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/headers/calendar_header.dart';
import '../../core/widgets/cards/day_calendar_grid.dart';
import '../../core/widgets/buttons/add_shoot_button.dart';

class HomeScreen extends StatelessWidget 
{
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: AddShootButton(
        onPressed: () {
          // Тут буде логіка створення зйомки
        },
      ),

      body: Row(
        children: [
          const AppSidebar(),   
          // Права частина
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CalendarHeader(),
                  const SizedBox(height: 32),

                  Expanded(
                    child: Stack(
                      children: [
                        // Календар
                        const Positioned.fill(
                          child: DayCalendarGrid(),
                        ),
                        
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}