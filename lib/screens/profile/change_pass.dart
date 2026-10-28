import 'package:flutter/material.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';


class ChangePassScreen extends StatelessWidget {
  const ChangePassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Reset Password',
      subtitle: 'Enter your old and new passwords.',
     
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Полe вводу з підписом
          const DefLabeledField(
            label: 'Old password',
            hintText: '••••••••',
            obscureText: true,
          ),

          const SizedBox(height: 16),

          // Полe вводу з підписом
          const DefLabeledField(
            label: 'New password',
            hintText: '••••••••',
            obscureText: true,
          ),

          const SizedBox(height: 16),

          // Головна кнопка
          DefPrimaryButton(
            text: 'Change password',
            onPressed: () {
            },
          ),
          const SizedBox(height: 8),

          // Назад на вхід
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DefTextButton(
                text: 'Back',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}


