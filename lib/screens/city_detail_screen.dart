import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/constants.dart';
import '../models/weather_model.dart';

// ============================================================
// ÉCRAN DÉTAIL D'UNE VILLE — CITY DETAIL SCREEN
// ============================================================

/// Affiche les informations météo détaillées d'une ville,
/// avec un widget carte stylisé et un bouton vers Google Maps.
///
/// Reçoit un [WeatherModel] via les arguments de navigation.
class CityDetailScreen extends StatefulWidget {
  const CityDetailScreen({super.key});

  @override
  State<CityDetailScreen> createState() => _CityDetailScreenState();
}

class _CityDetailScreenState extends State<CityDetailScreen> {
  /// Ouvre Google Maps dans l'application externe
  Future<void> _openInGoogleMaps(double lat, double lon, String cityName) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lon',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible d\'ouvrir Google Maps'),
            backgroundColor: Color(0xFFE94560),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Récupération du WeatherModel passé en argument
    final WeatherModel city =
        ModalRoute.of(context)!.settings.arguments as WeatherModel;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ----------------------------------------------------------
          // 1. SLIVER APP BAR (image + titre qui se rétracte)
          // ----------------------------------------------------------
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.surface,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                city.cityName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Fond gradient
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF0F3460),
                          Color(0xFF16213E),
                          Color(0xFF1A1A2E),
                        ],
                      ),
                    ),
                  ),
                  // Icône météo centrée (avec Hero)
                  Center(
                    child: Hero(
                      tag: 'weather-icon-${city.cityName}',
                      child: Image.network(
                        city.iconUrl,
                        width: 150,
                        height: 150,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return SizedBox(
                            width: 150,
                            height: 150,
                            child: Center(
                              child: CircularProgressIndicator(
                                value: progress.expectedTotalBytes != null
                                    ? progress.cumulativeBytesLoaded /
                                          progress.expectedTotalBytes!
                                    : null,
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stack) => const Icon(
                          Icons.cloud_off,
                          size: 100,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  // Overlay dégradé en bas pour lisibilité du titre
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppColors.background.withValues(alpha: 0.8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ----------------------------------------------------------
          // 2. CONTENU PRINCIPAL
          // ----------------------------------------------------------
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- a) Carte météo principale ---
                  _buildMainWeatherCard(city),

                  const SizedBox(height: 24),

                  // --- b) Titre section localisation ---
                  Text(
                    '📍 Localisation de ${city.cityName}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // --- c) Carte stylisée (sans Google Maps SDK) ---
                  _buildMapWidget(city),

                  const SizedBox(height: 20),

                  // --- d) Bouton retour ---
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      label: const Text(
                        'Retour aux résultats',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // CARTE MÉTÉO PRINCIPALE
  // ----------------------------------------------------------

  /// Construit la carte avec température, conditions et métriques.
  Widget _buildMainWeatherCard(WeatherModel city) {
    return Card(
      color: AppColors.card,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- Température + Description ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Grande température
                Text(
                  city.tempFormatted,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
                // Conditions
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      city.description,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${city.country} • ${city.mainCondition}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Ligne de séparation colorée
            Container(
              height: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.accent,
                    AppColors.primary.withValues(alpha: 0.2),
                  ],
                ),
                borderRadius: BorderRadius.circular(1),
              ),
            ),

            const SizedBox(height: 16),

            // --- Grid 2x2 des métriques ---
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    '🌡️',
                    'Ressenti',
                    city.feelsLikeFormatted,
                    AppColors.accent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricTile(
                    '💧',
                    'Humidité',
                    '${city.humidity}%',
                    AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    '💨',
                    'Vent',
                    '${city.windSpeed} m/s',
                    AppColors.success,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricTile(
                    '👁️',
                    'Visibilité',
                    city.visibilityFormatted,
                    AppColors.warning,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // TUILE DE MÉTRIQUE INDIVIDUELLE
  // ----------------------------------------------------------

  /// Construit une tuile de métrique (icône + label + valeur).
  Widget _buildMetricTile(
    String emoji,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // WIDGET CARTE STYLISÉE (remplace Google Maps SDK)
  // ----------------------------------------------------------

  /// Carte stylisée avec coordonnées et bouton vers Google Maps externe.
  /// Remplace le widget GoogleMap qui causait un crash natif Android.
  Widget _buildMapWidget(WeatherModel city) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
          width: 1,
        ),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F3460),
            Color(0xFF16213E),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Grille décorative façon carte géographique
            CustomPaint(
              size: const Size(double.infinity, 220),
              painter: _MapGridPainter(),
            ),

            // Contenu central
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icône pin animée
                  const Icon(
                    Icons.location_on,
                    size: 52,
                    color: Color(0xFFE94560),
                  ),
                  const SizedBox(height: 8),

                  // Nom de la ville
                  Text(
                    city.cityName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Coordonnées GPS
                  Text(
                    '${city.lat.toStringAsFixed(4)}° N   •   ${city.lon.toStringAsFixed(4)}° E',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Bouton ouvrir dans Google Maps
                  ElevatedButton.icon(
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text(
                      'Ouvrir dans Google Maps',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE94560),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 11,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 4,
                    ),
                    onPressed: () =>
                        _openInGoogleMaps(city.lat, city.lon, city.cityName),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------
// PAINTER : grille décorative façon carte
// ----------------------------------------------------------

/// Dessine une grille subtile pour simuler l'aspect d'une carte.
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..strokeWidth = 1;

    // Lignes horizontales
    for (double y = 0; y < size.height; y += 22) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    // Lignes verticales
    for (double x = 0; x < size.width; x += 22) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Cercles concentriques centrés (effet radar)
    final center = Offset(size.width / 2, size.height / 2);
    final radarPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (double r = 30; r < size.width; r += 40) {
      canvas.drawCircle(center, r, radarPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}