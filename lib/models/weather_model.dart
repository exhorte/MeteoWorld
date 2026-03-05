import 'package:intl/intl.dart';

// ============================================================
// MODÈLE DE DONNÉES MÉTÉO
// ============================================================

/// Représente les données météo d'une ville,
/// telles que retournées par l'API OpenWeatherMap.
class WeatherModel {
  /// Nom de la ville (ex : "Paris")
  final String cityName;

  /// Température actuelle en °C
  final double temperature;

  /// Température ressentie en °C
  final double feelsLike;

  /// Taux d'humidité en %
  final int humidity;

  /// Pression atmosphérique en hPa
  final int pressure;

  /// Description textuelle (ex : "nuageux")
  final String description;

  /// Code de l'icône météo (ex : "04d")
  final String icon;

  /// Catégorie météo principale (ex : "Clouds")
  final String mainCondition;

  /// Vitesse du vent en m/s
  final double windSpeed;

  /// Code pays ISO (ex : "FR")
  final String country;

  /// Latitude de la ville
  final double lat;

  /// Longitude de la ville
  final double lon;

  /// Visibilité en mètres
  final int visibility;

  /// Timestamp Unix (secondes) de la dernière mise à jour
  final int timestamp;

  // ----------------------------------------------------------
  // CONSTRUCTEUR
  // ----------------------------------------------------------

  /// Crée une instance de [WeatherModel] avec tous les champs requis.
  const WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.pressure,
    required this.description,
    required this.icon,
    required this.mainCondition,
    required this.windSpeed,
    required this.country,
    required this.lat,
    required this.lon,
    required this.visibility,
    required this.timestamp,
  });

  // ----------------------------------------------------------
  // FACTORY — PARSING JSON
  // ----------------------------------------------------------

  /// Crée un [WeatherModel] à partir de la réponse JSON d'OpenWeatherMap.
  ///
  /// Exemple de JSON attendu :
  /// ```json
  /// {
  ///   "name": "Paris",
  ///   "main": { "temp": 12.5, "feels_like": 10.2, "humidity": 78, "pressure": 1015 },
  ///   "weather": [{ "description": "nuageux", "icon": "04d", "main": "Clouds" }],
  ///   "wind": { "speed": 5.2 },
  ///   "sys": { "country": "FR" },
  ///   "coord": { "lat": 48.8566, "lon": 2.3522 },
  ///   "visibility": 10000,
  ///   "dt": 1700000000
  /// }
  /// ```
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // On extrait le premier élément du tableau "weather"
    final weather = json['weather'][0] as Map<String, dynamic>;

    return WeatherModel(
      cityName: json['name'] as String,
      temperature: (json['main']['temp'] as num).toDouble(),
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'] as int,
      pressure: json['main']['pressure'] as int,
      description: weather['description'] as String,
      icon: weather['icon'] as String,
      mainCondition: weather['main'] as String,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      country: json['sys']['country'] as String,
      lat: (json['coord']['lat'] as num).toDouble(),
      lon: (json['coord']['lon'] as num).toDouble(),
      visibility: json['visibility'] as int,
      timestamp: json['dt'] as int,
    );
  }

  // ----------------------------------------------------------
  // GETTERS UTILITAIRES
  // ----------------------------------------------------------

  /// URL complète de l'icône météo (taille 2x).
  String get iconUrl => 'https://openweathermap.org/img/wn/$icon@2x.png';

  /// Température formatée avec 1 décimale (ex : "12.5°C").
  String get tempFormatted => '${temperature.toStringAsFixed(1)}°C';

  /// Température ressentie formatée (ex : "10.2°C").
  String get feelsLikeFormatted => '${feelsLike.toStringAsFixed(1)}°C';

  /// Heure locale formatée depuis le timestamp Unix.
  ///
  /// Retourne un format "dd/MM/yyyy à HH:mm" (ex : "14/11/2023 à 15:30").
  String get formattedTime {
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return DateFormat('dd/MM/yyyy à HH:mm').format(date);
  }

  /// Visibilité formatée en km (ex : "10.0 km").
  String get visibilityFormatted =>
      '${(visibility / 1000).toStringAsFixed(1)} km';

  // ----------------------------------------------------------
  // DEBUG
  // ----------------------------------------------------------

  /// Affichage lisible pour le debug.
  @override
  String toString() {
    return 'WeatherModel('
        'city: $cityName, '
        'temp: $tempFormatted, '
        'description: $description, '
        'humidity: $humidity%, '
        'wind: ${windSpeed}m/s, '
        'country: $country'
        ')';
  }
}
