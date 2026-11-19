import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/widgets/cards/sidebar.dart';

class FormScreenLayout extends StatelessWidget {
  final String title;
  final int activeSidebarIndex;
  final Widget child;
  final Widget footer;
  final double maxWidth;

  const FormScreenLayout({
    super.key,
    required this.title,
    required this.activeSidebarIndex,
    required this.child,
    required this.footer,
    this.maxWidth = 600,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          AppSidebar(currentIndex: activeSidebarIndex),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Заголовок сторінки 
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Біла картка з формою
                  Expanded(
                    child: Center(
                      child: Container(
                        width: maxWidth,
                        constraints: const BoxConstraints(maxHeight: 800),
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Тіло форми (поля)
                            child,
                            const SizedBox(height: 32),
                            // Футер (кнопки)
                            footer,
                          ],
                        ),
                      ),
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