import 'package:flutter/material.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../core/repositories/auth_repository.dart';
import '../../screens/auth/login.dart';

class ChangePassScreen extends StatefulWidget {
  const ChangePassScreen({super.key});

  @override
  State<ChangePassScreen> createState() => _ChangePassScreenState();
}

class _ChangePassScreenState extends State<ChangePassScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _oldPassController = TextEditingController();
  final _newPassController = TextEditingController();
  
  bool _isLoading = false;
  final _authRepo = AuthRepository();

  @override
  void dispose() {
    _oldPassController.dispose();
    _newPassController.dispose();
    super.dispose();
  }

  Future<void> _handleChangePassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _authRepo.changePasswordWithReauth(
        oldPassword: _oldPassController.text,
        newPassword: _newPassController.text,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Пароль успішно змінено!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);

    } catch (e) {
      if (!mounted) return;
      String errorMsg = e.toString().replaceAll('Exception: ', '');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg), backgroundColor: Colors.redAccent),
      );

      if (errorMsg.contains('увійдіть знову')) {
        await AuthRepository().signOut();
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Reset Password',
      subtitle: 'Enter your old and new passwords.',
     
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Старий пароль
            DefLabeledField(
              label: 'Old password',
              hintText: '••••••••',
              obscureText: true,
              controller: _oldPassController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введіть старий пароль';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Новий пароль
            DefLabeledField(
              label: 'New password',
              hintText: '••••••••',
              obscureText: true,
              controller: _newPassController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Введіть новий пароль';
                }
                if (value.length < 6) {
                  return 'Пароль має містити мінімум 6 символів';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Кнопка зміни або спінер
            _isLoading 
                ? const Center(child: CircularProgressIndicator())
                : DefPrimaryButton(
                    text: 'Change password',
                    onPressed: _handleChangePassword,
                  ),
            const SizedBox(height: 8),

            // Назад
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DefTextButton(
                  text: 'Back',
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}