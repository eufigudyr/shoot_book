import 'dart:async';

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
import '../../core/providers/user_scoped_provider.dart';

void _syncProviderUser(UserScopedProvider provider, String? userId) {
  if (provider.userId == userId) return;
  unawaited(Future<void>.microtask(() => provider.setUserId(userId)));
}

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
          ChangeNotifierProxyProvider<AppAuthProvider, LocationProvider>(
            create: (_) => LocationProvider(),
            update: (_, auth, provider) {
              final value = provider ?? LocationProvider();
              _syncProviderUser(value, auth.user?.uid);
              return value;
            },
          ),
          ChangeNotifierProxyProvider<AppAuthProvider, PropProvider>(
            create: (_) => PropProvider(),
            update: (_, auth, provider) {
              final value = provider ?? PropProvider();
              _syncProviderUser(value, auth.user?.uid);
              return value;
            },
          ),
          ChangeNotifierProxyProvider<AppAuthProvider, ParticipantProvider>(
            create: (_) => ParticipantProvider(),
            update: (_, auth, provider) {
              final value = provider ?? ParticipantProvider();
              _syncProviderUser(value, auth.user?.uid);
              return value;
            },
          ),
          ChangeNotifierProxyProvider<AppAuthProvider, ShootProvider>(
            create: (_) => ShootProvider(),
            update: (_, auth, provider) {
              final value = provider ?? ShootProvider();
              _syncProviderUser(value, auth.user?.uid);
              return value;
            },
          ),
        ],
        child: const MyApp(),
      ),
    ),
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
