import 'package:flutter/material.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../screens/auth/login.dart';

class ForgotPassScreen extends StatelessWidget {
  const ForgotPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Reset Password',
      subtitle: 'Enter your email to receive a recovery link.',
     
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Полe вводу з підписом
          const DefLabeledField(
            label: 'Email Address',
            hintText: 'studioname@gmail.com',
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 16),

          // Головна кнопка
          DefPrimaryButton(
            text: 'Send Reset Link',
            onPressed: () {
            },
          ),
          const SizedBox(height: 8),

          // Назад на вхід
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DefTextButton(
                text: 'Back to Sign In',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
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


