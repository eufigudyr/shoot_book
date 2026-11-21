import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'core/theme/colors.dart';
import 'screens/auth/login.dart';
import 'screens/home/home.dart';
import 'package:aptabase_flutter/aptabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/location_provider.dart';
import '../../core/providers/prop_provider.dart';
import '../../core/providers/participant_provider.dart';
import '../../core/providers/shoot_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Aptabase.init("A-EU-9039016423");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SentryFlutter.init(
    (options) {
      options.dsn = 'https://11450806b4468e36f996913c79c92044@o4512334720401408.ingest.de.sentry.io/4512334735343696';
      options.tracesSampleRate = 1.0;
    },
    appRunner: () => runApp(
  MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AppAuthProvider()),
      ChangeNotifierProvider(create: (_) => LocationProvider()..loadLocations()), 
      ChangeNotifierProvider(create: (_) => PropProvider()..loadProps()), 
      ChangeNotifierProvider(create: (_) => ParticipantProvider()..loadParticipants()), 
      ChangeNotifierProvider(create: (_) => ShootProvider()..loadShoots()),

    ],
    child: const MyApp(),
  ),
)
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

      home: Consumer<AppAuthProvider>(
        builder: (context, auth, child) {
          if (auth.isAuthenticated) {
            return const HomeScreen();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}