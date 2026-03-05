import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/weather_model.dart';

// ============================================================
// WIDGET — TABLEAU MÉTÉO (LISTE DE CARTES)
// ============================================================

/// Affiche la liste des villes météo sous forme de cartes cliquables.
///
/// Chaque carte montre : icône météo, nom de ville, pays,
/// description, température, humidité et vent.
///
/// Paramètres :
/// - [cities] : liste des données météo à afficher
/// - [onCityTap] : callback appelé quand l'utilisateur tape sur une ville
class WeatherTable extends StatelessWidget {
  /// Liste des données météo
  final List<WeatherModel> cities;

  /// Callback quand l'utilisateur tape sur une carte
  final Function(WeatherModel) onCityTap;

  const WeatherTable({
    super.key,
    required this.cities,
    required this.onCityTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // Optimisation : pas de scroll si embarqué dans un autre scroll
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: cities.length,
      itemBuilder: (context, index) {
        final city = cities[index];

        // --- Animation cascade : chaque carte apparaît 100ms après la précédente ---
        return TweenAnimationBuilder<double>(
          // Durée proportionnelle à l'index pour l'effet cascade
          duration: Duration(milliseconds: 400 + (index * 100)),
          tween: Tween<double>(begin: 0.0, end: 1.0),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                // Glissement vertical de 30px vers 0
                offset: Offset(0, 30 * (1 - value)),
                child: child,
              ),
            );
          },
          child: _WeatherCard(
            city: city,
            index: index,
            onTap: () => onCityTap(city),
          ),
        );
      },
    );
  }
}

// ============================================================
// CARTE MÉTÉO INDIVIDUELLE (PRIVÉE)
// ============================================================

/// Carte affichant les informations météo d'une seule ville.
class _WeatherCard extends StatelessWidget {
  /// Données météo de la ville
  final WeatherModel city;

  /// Index dans la liste (pour l'alternance de couleur)
  final int index;

  /// Callback au tap
  final VoidCallback onTap;

  const _WeatherCard({
    required this.city,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Couleur alternée : index pair → card, impair → légèrement plus sombre
    final cardColor = index.isEven
        ? AppColors.card
        : AppColors.card.withValues(alpha: 0.7);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.3),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: AppColors.primary.withValues(alpha: 0.2),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // --- a) Icône météo réelle de l'API (avec Hero) ---
                Hero(
                  tag: 'weather-icon-${city.cityName}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      city.iconUrl,
                      width: 50,
                      height: 50,
                      // Indicateur de progression avec pourcentage
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return SizedBox(
                          width: 50,
                          height: 50,
                          child: CircularProgressIndicator(
                            value: progress.expectedTotalBytes != null
                                ? progress.cumulativeBytesLoaded /
                                      progress.expectedTotalBytes!
                                : null,
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        );
                      },
                      // Icône par défaut en cas d'erreur réseau
                      errorBuilder: (context, error, stack) => const Icon(
                        Icons.cloud_off,
                        size: 50,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // --- b) Nom de la ville + pays + description ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nom de la ville
                      Text(
                        city.cityName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Pays + description
                      Text(
                        '${city.country}  •  ${city.description}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // --- c) Température + humidité + vent ---
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Température
                    Text(
                      city.tempFormatted,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Humidité
                    Text(
                      '💧 ${city.humidity}%',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                      ),
                    ),
                    // Vent
                    Text(
                      '💨 ${city.windSpeed} m/s',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
