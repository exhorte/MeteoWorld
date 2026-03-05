import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/constants.dart';
import '../models/weather_model.dart';
import '../widgets/weather_table.dart';

// ============================================================
// ÉCRAN DES RÉSULTATS — RESULT SCREEN
// ============================================================

/// Affiche les données météo de toutes les villes récupérées.
///
/// Reçoit la liste des [WeatherModel] via les arguments de navigation.
/// Permet de consulter le détail d'une ville ou de relancer le chargement.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Récupération des données passées en argument de navigation
    final List<WeatherModel> cities =
        ModalRoute.of(context)!.settings.arguments as List<WeatherModel>;

    // Date et heure actuelles formatées
    final now = DateFormat('dd/MM/yyyy à HH:mm').format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.background,

      // --- APPBAR ---
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        // Titre
        title: const Text(
          'Résultats Météo 🌍',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),

        // Bouton retour → revenir à l'accueil
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          tooltip: 'Retour à l\'accueil',
          onPressed: () {
            Navigator.popUntil(context, ModalRoute.withName('/'));
          },
        ),

        // Bouton rafraîchir → relancer le chargement
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.primary),
            tooltip: 'Actualiser',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/loading');
            },
          ),
        ],
      ),

      // --- BODY ---
      body: Column(
        children: [
          // --- a) Bandeau d'information en haut ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.surface,
                  AppColors.surface.withValues(alpha: 0.5),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre avec date
                Text(
                  '📡 Données en temps réel',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mis à jour le $now',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                // Ligne de séparation colorée
                Container(
                  height: 3,
                  width: 60,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),

          // --- b) Liste des villes (WeatherTable) avec Pull to Refresh ---
          Expanded(
            child: RefreshIndicator(
              color: const Color(0xFFE94560),
              onRefresh: () async {
                Navigator.pushReplacementNamed(context, '/loading');
              },
              child: WeatherTable(
                cities: cities,
                onCityTap: (city) {
                  Navigator.pushNamed(context, '/detail', arguments: city);
                  // SnackBar d'info après navigation
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('📍 Affichage de ${city.cityName}'),
                      duration: const Duration(seconds: 1),
                      backgroundColor: const Color(0xFF0F3460),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // --- c) Barre du bas ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Info à gauche
                Text(
                  '${cities.length} villes • Actualisé maintenant',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),

                // Bouton recommencer à droite
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/loading');
                  },
                  icon: const Icon(Icons.replay, color: Colors.white, size: 18),
                  label: const Text(
                    'Recommencer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
