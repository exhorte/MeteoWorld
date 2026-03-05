import 'package:flutter/material.dart';

// ============================================================
// COULEURS DE L'APPLICATION
// ============================================================

/// Palette de couleurs principale (mode sombre par défaut).
class AppColors {
  // Empêche l'instanciation directe
  AppColors._();

  // --- Arrière-plan & surfaces ---
  /// Fond général de l'application
  static const Color background = Color(0xFF1A1A2E);

  /// Fond des surfaces secondaires (cartes, bottom sheets…)
  static const Color surface = Color(0xFF16213E);

  /// Fond des cartes météo
  static const Color card = Color(0xFF0F3460);

  // --- Couleurs d'accentuation ---
  /// Couleur principale (boutons, icônes actives)
  static const Color primary = Color(0xFF00B4D8);

  /// Couleur d'accent (alertes, mise en évidence)
  static const Color accent = Color(0xFFE94560);

  // --- Textes ---
  /// Texte principal
  static const Color text = Colors.white;

  /// Texte secondaire / sous-titres
  static const Color textSecondary = Color(0xFFB0BEC5);

  // --- États ---
  /// Indicateur de succès (vert)
  static const Color success = Color(0xFF06D6A0);

  /// Indicateur d'avertissement (jaune)
  static const Color warning = Color(0xFFFFD166);

  // ----------------------------------------------------------
  // MODE CLAIR
  // ----------------------------------------------------------

  /// Palette de couleurs pour le mode clair.
  static const light = _AppColorsLight();
}

/// Couleurs dédiées au mode clair.
///
/// Utilisé via [AppColors.light.background], [AppColors.light.primary], etc.
class _AppColorsLight {
  const _AppColorsLight();

  /// Fond général (mode clair)
  Color get background => const Color(0xFFF8F9FA);

  /// Fond des surfaces (mode clair)
  Color get surface => Colors.white;

  /// Fond des cartes météo (mode clair)
  Color get card => const Color(0xFFE3F2FD);

  /// Couleur principale (mode clair)
  Color get primary => const Color(0xFF0077B6);

  /// Couleur d'accent (mode clair) — identique au mode sombre
  Color get accent => const Color(0xFFE94560);

  /// Texte principal (mode clair)
  Color get text => const Color(0xFF1A1A2E);

  /// Texte secondaire (mode clair)
  Color get textSecondary => const Color(0xFF6C757D);
}

// ============================================================
// CONSTANTES GLOBALES DE L'APPLICATION
// ============================================================

/// Regroupe toutes les constantes métier et de configuration.
class AppConstants {
  // Empêche l'instanciation directe
  AppConstants._();

  // --- Villes disponibles ---
  /// Liste des villes affichées dans l'application
  static const List<String> cities = [
    'Paris',
    'London',
    'Tokyo',
    'New York',
    'Dakar',
  ];

  // --- API OpenWeatherMap ---
  /// Clé d'authentification pour l'API OpenWeatherMap
  static const String apiKey = '61527102016ccaa93199d1ec61c75aa6';

  /// URL de base de l'API (sans slash final)
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  /// Intervalle entre deux récupérations météo lors du chargement
  static const Duration fetchInterval = Duration(seconds: 2);

  // --- Messages de chargement dynamiques ---
  /// Messages affichés pendant la récupération des données météo
  static const List<String> loadingMessages = [
    'Récupération des données météo en cours…',
    'Connexion aux serveurs météorologiques…',
    'Analyse des conditions climatiques…',
  ];
}
