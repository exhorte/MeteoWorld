// MeteoWorld - L3 GL ISI 2026

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'screens/city_detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/loading_screen.dart';
import 'screens/result_screen.dart';

void main() {
  // S'assure que les services Flutter sont initialisés avant de lancer l'app
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    // Injection du ThemeNotifier pour la gestion du mode sombre/clair
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const MeteoApp(),
    ),
  );
}

class MeteoApp extends StatelessWidget {
  const MeteoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // On écoute les changements de thème via Consumer
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return MaterialApp(
          title: 'MeteoWorld',
          debugShowCheckedModeBanner: false,

          // --- Thèmes ---
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          // Bascule de thème pilotée par le notifier
          themeMode: themeNotifier.isDark ? ThemeMode.dark : ThemeMode.light,

          // --- Navigation ---
          initialRoute: '/',
          routes: {
            '/': (context) => const HomeScreen(),
            '/loading': (context) => const LoadingScreen(),
            '/result': (context) => const ResultScreen(),
            '/detail': (context) => const CityDetailScreen(),
          },
        );
      },
    );
  }
}
