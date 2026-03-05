import 'package:flutter/material.dart';
import 'constants.dart';

// ============================================================
// THÈMES DE L'APPLICATION
// ============================================================

/// Fournit les thèmes sombre et clair de l'application.
class AppTheme {
  // Empêche l'instanciation directe
  AppTheme._();

  // ----------------------------------------------------------
  // THÈME SOMBRE (par défaut)
  // ----------------------------------------------------------

  /// Retourne le [ThemeData] complet pour le mode sombre.
  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,

      // --- Fond principal ---
      scaffoldBackgroundColor: AppColors.background,

      // --- Palette de couleurs ---
      colorScheme: const ColorScheme.dark(
        surface: AppColors.surface,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.text,
        error: AppColors.accent,
        onError: Colors.white,
      ),

      // --- AppBar ---
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // --- Cartes ---
      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // --- Bouton élevé ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            fontFamily: 'sans-serif',
          ),
        ),
      ),

      // --- Bouton flottant ---
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
      ),

      // --- Typographie ---
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        displayMedium: TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        titleLarge: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'sans-serif',
        ),
        titleMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'sans-serif',
        ),
        bodyLarge: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontFamily: 'sans-serif',
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontFamily: 'sans-serif',
        ),
        labelLarge: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
      ),

      // --- Diviseur ---
      dividerColor: AppColors.surface,
    );
  }

  // ----------------------------------------------------------
  // THÈME CLAIR
  // ----------------------------------------------------------

  /// Retourne le [ThemeData] complet pour le mode clair.
  static ThemeData lightTheme() {
    final light = AppColors.light;

    return ThemeData(
      brightness: Brightness.light,

      // --- Fond principal ---
      scaffoldBackgroundColor: light.background,

      // --- Palette de couleurs ---
      colorScheme: ColorScheme.light(
        surface: light.surface,
        primary: light.primary,
        secondary: light.accent,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: light.text,
        error: light.accent,
        onError: Colors.white,
      ),

      // --- AppBar ---
      appBarTheme: AppBarTheme(
        backgroundColor: light.primary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // --- Cartes ---
      cardTheme: CardThemeData(
        color: light.card,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // --- Bouton élevé ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: light.accent,
          foregroundColor: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            fontFamily: 'sans-serif',
          ),
        ),
      ),

      // --- Bouton flottant ---
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: light.primary,
        foregroundColor: Colors.white,
        elevation: 6,
      ),

      // --- Typographie ---
      textTheme: TextTheme(
        displayLarge: TextStyle(
          color: light.text,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        displayMedium: TextStyle(
          color: light.text,
          fontSize: 26,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
        titleLarge: TextStyle(
          color: light.text,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          fontFamily: 'sans-serif',
        ),
        titleMedium: TextStyle(
          color: light.textSecondary,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'sans-serif',
        ),
        bodyLarge: TextStyle(
          color: light.text,
          fontSize: 16,
          fontFamily: 'sans-serif',
        ),
        bodyMedium: TextStyle(
          color: light.textSecondary,
          fontSize: 14,
          fontFamily: 'sans-serif',
        ),
        labelLarge: TextStyle(
          color: light.text,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          fontFamily: 'sans-serif',
        ),
      ),

      // --- Diviseur ---
      dividerColor: const Color(0xFFDEE2E6),
    );
  }
}

// ============================================================
// GESTIONNAIRE DE THÈME (ChangeNotifier)
// ============================================================

/// Gère le thème actif de l'application et notifie les widgets abonnés.
///
/// À enregistrer dans un [ChangeNotifierProvider] (package provider).
///
/// Exemple d'utilisation :
/// ```dart
/// final notifier = context.watch<ThemeNotifier>();
/// MaterialApp(theme: notifier.currentTheme);
/// ```
class ThemeNotifier extends ChangeNotifier {
  // Thème sombre activé par défaut
  bool _isDark = true;

  /// Indique si le mode sombre est actuellement actif.
  bool get isDark => _isDark;

  /// Retourne le [ThemeData] correspondant au mode actif.
  ThemeData get currentTheme =>
      _isDark ? AppTheme.darkTheme() : AppTheme.lightTheme();

  /// Bascule entre le mode sombre et le mode clair,
  /// puis notifie tous les widgets abonnés.
  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}
