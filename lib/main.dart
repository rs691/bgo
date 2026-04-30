import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';

import 'shell.dart';
import 'home/home_screen.dart';
import 'fcm/fcm_screen.dart';
import 'iam/iam_screen.dart';
import 'games/games_screen.dart';
import 'fcm/fcm_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (Requires google-services.json to be present in android/app)
  try {
    await Firebase.initializeApp();
    await FcmService().initialize();
  } catch (e) {
    debugPrint(
      'Firebase initialization failed (is google-services.json missing?): $e',
    );
  }

  runApp(const MyApp());
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(path: '/fcm', builder: (context, state) => const FcmScreen()),
        GoRoute(path: '/iam', builder: (context, state) => const IamScreen()),
        GoRoute(
          path: '/games',
          builder: (context, state) => const GamesScreen(),
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Harness App',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF000000),
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.grey,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF111111),
          indicatorColor: Color(0xFF333333),
        ),
      ),
      routerConfig: _router,
    );
  }
}
