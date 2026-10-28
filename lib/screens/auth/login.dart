import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../screens/auth/register.dart';
import '../../screens/auth/forgot_pass.dart';
import '../../screens/home/home.dart';
// import 'package:aptabase_flutter/aptabase_flutter.dart';
// import 'package:sentry_flutter/sentry_flutter.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Welcome Back',
      subtitle: 'Sign in to manage your photoshoots',
     
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Поля вводу з підписами
          const DefLabeledField(
            label: 'Email Address',
            hintText: 'studioname@gmail.com',
            keyboardType: TextInputType.emailAddress,
          ),
          
          const DefLabeledField(
            label: 'Password',
            hintText: '••••••••',
            obscureText: true,
          ),


          // Кнопка "Забули пароль?"
          Align(
            alignment: Alignment.centerRight,
            child: DefTextButton(
              text: 'Forgot Password?',
              onPressed: () {
                    Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ForgotPassScreen()),
                  );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Головна кнопка
          DefPrimaryButton(
            text: 'Sign In',
            onPressed: () {
                    Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                //   try {
                //   throw Exception('Test error for Sentry from ShootBook'); // Штучна помилка
                // } catch (e, stackTrace) {
                //   await Sentry.captureException(e, stackTrace: stackTrace); // Відправляємо в Sentry
                //   // Після цього можна продовжити навігацію або показати повідомлення
                // }
            },
          ),
          const SizedBox(height: 8),

          // Реєстрація
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Don't have an account?", style: TextStyle(color: AppColors.textMain)),
              DefTextButton(
                text: 'Sign Up',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}


