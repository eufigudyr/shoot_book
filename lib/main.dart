import 'package:flutter/material.dart';
import 'core/theme/colors.dart';
import 'screens/auth/login.dart';
import 'package:aptabase_flutter/aptabase_flutter.dart';

void main() async 
{
  WidgetsFlutterBinding.ensureInitialized();
  await Aptabase.init("A-EU-9039016423"); 

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShootBook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter', 
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      
      home: const LoginScreen(),
    );
  }
}