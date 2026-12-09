import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'core/theme/colors.dart';
import 'screens/auth/login.dart';
import 'screens/home/home.dart';

import 'package:aptabase_flutter/aptabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'firebase_options.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/location_provider.dart';
import '../../core/providers/prop_provider.dart';
import '../../core/providers/participant_provider.dart';
import '../../core/providers/shoot_provider.dart';
import '../../core/providers/firestore_sync_provider.dart';
import '../../core/providers/supabase_storage_provider.dart';
import '../../core/providers/user_scoped_provider.dart';

void _syncProviderUser(UserScopedProvider provider, String? userId) {
  if (provider.userId == userId) return;
  unawaited(Future<void>.microtask(() => provider.setUserId(userId)));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );
  await Supabase.initialize(
    url: 'https://wgmwpvjrajdvvzstbvwq.supabase.co',
    publishableKey: 'sb_publishable_GX7bPaLCDm_HZEK2OVlQVw_eAD8dhox',
  );
  await Aptabase.init("A-EU-9039016423");

  await SentryFlutter.init(
    (options) {
      options.dsn = 'https://11450806b4468e36f996913c79c92044@o4512334720401408.ingest.de.sentry.io/4512334735343696';
      options.tracesSampleRate = 1.0;
    },
    appRunner: () => runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: FirestoreSyncProvider.instance),
          ChangeNotifierProvider(create: (_) => AppAuthProvider()),
          ChangeNotifierProxyProvider<AppAuthProvider, SupabaseStorageProvider>(
            create: (_) => SupabaseStorageProvider(),
            update: (_, auth, provider) {
              final value = provider ?? SupabaseStorageProvider();
              value.setUserId(auth.user?.uid);
              return value;
            },
          ),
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

      builder: (context, child) {
        return Consumer<FirestoreSyncProvider>(
          builder: (context, sync, _) {
            final message =
                sync.lastError ??
                (sync.pendingWrites > 0
                    ? 'Changes saved on this device and waiting to sync.'
                    : null);
            return Column(
              children: [
                if (message != null)
                  Material(
                    color: sync.lastError == null
                        ? AppColors.background
                        : Colors.red.shade50,
                    child: SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              sync.lastError == null
                                  ? Icons.cloud_upload_outlined
                                  : Icons.cloud_off,
                              color: sync.lastError == null
                                  ? AppColors.primary
                                  : Colors.redAccent,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(message)),
                            if (sync.lastError != null)
                              IconButton(
                                tooltip: 'Dismiss',
                                onPressed: sync.dismissError,
                                icon: const Icon(Icons.close),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Expanded(child: child ?? const SizedBox.shrink()),
              ],
            );
            
          },
        );
      },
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
