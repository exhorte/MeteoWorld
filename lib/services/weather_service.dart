import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../models/weather_model.dart';

// ============================================================
// SERVICE MÉTÉO — APPELS API OPENWEATHERMAP
// ============================================================

/// Service responsable de la récupération des données météo
/// depuis l'API OpenWeatherMap.
class WeatherService {
  // ----------------------------------------------------------
  // RÉCUPÉRER LA MÉTÉO D'UNE VILLE
  // ----------------------------------------------------------

  /// Récupère les données météo pour une [city] donnée.
  ///
  /// Retourne un [WeatherModel] en cas de succès.
  /// Lance une [Exception] avec un message explicite en cas d'erreur.
  Future<WeatherModel> fetchWeather(String city) async {
    // Construction de l'URL avec les paramètres requis
    final url = Uri.parse(
      '${AppConstants.baseUrl}/weather'
      '?q=$city'
      '&appid=${AppConstants.apiKey}'
      '&units=metric'
      '&lang=fr',
    );

    try {
      // Requête GET avec un timeout de 10 secondes
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      // --- Traitement selon le code HTTP ---
      switch (response.statusCode) {
        case 200:
          // Succès : on parse le JSON en WeatherModel
          final json = jsonDecode(response.body) as Map<String, dynamic>;
          return WeatherModel.fromJson(json);

        case 401:
          throw Exception('Clé API invalide');

        case 404:
          throw Exception('Ville $city introuvable');

        default:
          throw Exception('Erreur serveur: ${response.statusCode}');
      }
    } on SocketException {
      // Pas de connexion internet
      throw Exception('Pas de connexion internet');
    } on Exception {
      // On laisse remonter les exceptions déjà formatées
      rethrow;
    } catch (e) {
      // Erreur inattendue (timeout, parsing, etc.)
      throw Exception('Erreur inattendue: $e');
    }
  }

  // ----------------------------------------------------------
  // RÉCUPÉRER LA MÉTÉO DE TOUTES LES VILLES
  // ----------------------------------------------------------

  /// Récupère les données météo de toutes les villes
  /// définies dans [AppConstants.cities] en parallèle.
  ///
  /// Les villes qui échouent sont ignorées (log en console),
  /// seules les villes réussies sont retournées.
  Future<List<WeatherModel>> fetchAllCities() async {
    // Lancement de tous les appels en parallèle avec Future.wait
    final results = await Future.wait(
      AppConstants.cities.map((city) => _fetchWeatherSafe(city)),
    );

    // On filtre les résultats null (villes en erreur)
    return results.whereType<WeatherModel>().toList();
  }

  // ----------------------------------------------------------
  // MÉTHODE PRIVÉE — APPEL SÉCURISÉ PAR VILLE
  // ----------------------------------------------------------

  /// Version "safe" de [fetchWeather] qui retourne null
  /// au lieu de lancer une exception en cas d'erreur.
  ///
  /// Permet de ne pas bloquer les autres appels dans [fetchAllCities].
  Future<WeatherModel?> _fetchWeatherSafe(String city) async {
    try {
      return await fetchWeather(city);
    } catch (e) {
      // Log de l'erreur en console pour faciliter le debug
      if (kDebugMode) {
        print('⚠️ Erreur pour $city : $e');
      }
      return null;
    }
  }
}
