import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/inputs/def_text_field.dart';
import '../../core/widgets/buttons/def_primary_button.dart';
import '../../core/widgets/buttons/def_text_button.dart';
import '../../core/widgets/forms/auth_form.dart';
import '../../screens/auth/register.dart';
import '../../screens/auth/forgot_pass.dart';
import '../../screens/home/home.dart';
import '../../core/repositories/auth_repository.dart';
import 'package:aptabase_flutter/aptabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  final _authRepo = AuthRepository();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {

    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _authRepo.signIn(
        email: _emailController.text,
        password: _passwordController.text,
      );

      Aptabase.instance.trackEvent("user_logged_in");

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );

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
      title: 'Welcome Back',
      subtitle: 'Sign in to manage your photoshoots',
     
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Email
            DefLabeledField(
              label: 'Email Address',
              hintText: 'studioname@gmail.com',
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Введіть email';
                }
                // Перевірка формату
                final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                if (!emailRegex.hasMatch(value)) {
                  return 'Невірний формат email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Пароль
            DefLabeledField(
              label: 'Password',
              hintText: '••••••••',
              obscureText: true,
              controller: _passwordController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Введіть пароль';
                }
                return null;
              },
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

            // Кнопка входу або спінер
            _isLoading 
                ? const Center(child: CircularProgressIndicator())
                : DefPrimaryButton(
                    text: 'Sign In',
                    onPressed: _handleLogin,
                  ),
            const SizedBox(height: 8),

            // Перехід на реєстрацію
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
      ),
    );
  }
}