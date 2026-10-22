import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../screens/auth/login.dart';
import '../../screens/home/home.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Create Account',
      subtitle: 'Organize your creative vision flawlessly',
     
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          
          // Поля вводу з підписами
          const DefLabeledField(
            label: 'Full Name',
            hintText: 'Name Surname',
          ),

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

          const DefLabeledField(
            label: 'Confirm Password',
            hintText: '••••••••',
            obscureText: true,
          ),

          const SizedBox(height: 16),

          // Головна кнопка
          DefPrimaryButton(
            text: 'Sign Up',
            onPressed: () {
                    Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
            }
          ),
          const SizedBox(height: 8),

          // Логін
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account?", style: TextStyle(color: AppColors.textMain)),
              DefTextButton(
                text: 'Sign In',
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


