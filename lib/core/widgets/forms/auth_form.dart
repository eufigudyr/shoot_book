import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../brand/logo.dart';

class AuthForm extends StatelessWidget {
  //Вміст
  final Widget child;

  final String title;
  final String subtitle;

  const AuthForm({
    super.key,
    required this.child,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 450),
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
              decoration: BoxDecoration(
                // Біла картка
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textHeading.withValues(alpha: 0.05),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Лого
                  const Logo(),
                  const SizedBox(height: 16),

                  // Заголовок
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Підзаголовок
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                    color: AppColors.textMain, 
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Вміст екрану
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}