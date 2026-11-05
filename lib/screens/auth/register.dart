import 'package:flutter/material.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../core/repositories/auth_repository.dart';
import 'package:aptabase_flutter/aptabase_flutter.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  final _authRepo = AuthRepository();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _authRepo.signUp(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );

      Aptabase.instance.trackEvent("user_registered");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Реєстрація успішна! Тепер ви можете увійти.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')), 
          backgroundColor: Colors.redAccent,
        ),
      );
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
      title: 'Create Account',
      subtitle: 'Join us to manage your photoshoots',
      
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Поле Ім'я
            DefLabeledField(
              label: 'Full Name',
              hintText: 'John Doe',
              controller: _nameController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Будь ласка, введіть ім\'я';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Поле Email
            DefLabeledField(
              label: 'Email Address',
              hintText: 'studioname@gmail.com',
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Будь ласка, введіть email';
                }
                final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                if (!emailRegex.hasMatch(value)) {
                  return 'Невірний формат email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Поле Пароля
            DefLabeledField(
              label: 'Password',
              hintText: '••••••••',
              obscureText: true,
              controller: _passwordController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Будь ласка, введіть пароль';
                }
                if (value.length < 6) {
                  return 'Пароль має містити мінімум 6 символів';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DefLabeledField(
              label: 'Confirm Password',
              hintText: '••••••••',
              obscureText: true,
              controller: _confirmPasswordController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Будь ласка, підтвердіть пароль';
                }
                if (value != _passwordController.text) {
                  return 'Паролі не збігаються';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Кнопка реєстрації
            _isLoading 
                ? const Center(child: CircularProgressIndicator())
                : DefPrimaryButton(
                    text: 'Sign Up',
                    onPressed: _handleRegister,
                  ),
            
            const SizedBox(height: 16),

            // Перехід назад
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Already have an account? "),
                DefTextButton(
                  text: 'Sign In',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}