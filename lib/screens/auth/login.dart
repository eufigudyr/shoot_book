import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          // Дозволяє прокручувати, якщо відкриється клавіатура
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              // Макс ширина картки для десктопу
              constraints: const BoxConstraints(maxWidth: 450),
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textHeading.withOpacity(0.05),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Картка займає лише потрібну висоту
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Лого та назва
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'ShootBook',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textHeading,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Заголовок
                  const Text(
                    'Welcome Back',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textHeading,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Log in to continue managing your shoots',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMain, fontSize: 14),
                  ),
                  const SizedBox(height: 32),

                  // Поле Email
                  const Text(
                    'Email Address',
                    style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textMain, fontSize: 14),
                  ),
                  const DefTextField(
                    hintText: 'studioname@gmail.com',
                  ),
                  const SizedBox(height: 16),

                  // Поле Пароля
                  const Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textMain, fontSize: 14),
                  ),
                  const DefTextField(
                    hintText: '••••••••',
                    obscureText: true,
                  ),

                  // Кнопка Забули пароль?
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {

                      },
                      child: const Text(
                        'Forgot password?',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Кнопка входу
                  DefPrimaryButton(
                    text: 'Sign In',
                    onPressed: () {

                    },
                  ),

                  const SizedBox(height: 8),

                  // Перехід на реєстрацію
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(color: AppColors.textMain),
                      ),
                      TextButton(
                        onPressed: () {

                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}