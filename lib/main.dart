import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'core/theme/colors.dart';
import 'screens/auth/login.dart';
import 'package:aptabase_flutter/aptabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Aptabase.init("A-EU-9039016423");

  await SentryFlutter.init(
    (options) {
      options.dsn = 'https://11450806b4468e36f996913c79c92044@o4512334720401408.ingest.de.sentry.io/4512334735343696'; // Вставте скопійований DSN
      options.tracesSampleRate = 1.0;
    },

    appRunner: () => runApp(const MyApp()),
  );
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