import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../widgets/animated_gauge.dart';

// ============================================================
// ÉCRAN DE CHARGEMENT — LOADING SCREEN
// ============================================================

/// Écran de chargement affiché pendant la récupération
/// des données météo de toutes les villes.
///
/// Affiche une jauge animée, des messages dynamiques,
/// et gère les erreurs réseau.
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  // ----------------------------------------------------------
  // VARIABLES D'ÉTAT
  // ----------------------------------------------------------

  /// Progression de la jauge (0.0 → 1.0)
  double _progress = 0.0;

  /// Index du message dynamique affiché
  int _messageIndex = 0;

  /// Indicateur de chargement en cours
  // ignore: unused_field
  bool _isLoading = true;

  /// Indicateur d'erreur
  bool _hasError = false;

  /// Message d'erreur à afficher
  String _errorMessage = '';

  /// Données météo récupérées
  List<WeatherModel> _weatherData = [];

  /// Timer pour l'animation de la barre de progression
  Timer? _progressTimer;

  /// Timer pour le changement de message dynamique
  Timer? _messageTimer;

  // ----------------------------------------------------------
  // CYCLE DE VIE
  // ----------------------------------------------------------

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  @override
  void dispose() {
    // On annule les timers pour éviter les fuites mémoire
    _progressTimer?.cancel();
    _messageTimer?.cancel();
    super.dispose();
  }

  // ----------------------------------------------------------
  // LOGIQUE DE CHARGEMENT
  // ----------------------------------------------------------

  /// Lance (ou relance) le processus de chargement complet.
  void _startLoading() {
    // Annulation des timers précédents (utile en cas de relance)
    _progressTimer?.cancel();
    _messageTimer?.cancel();

    // Réinitialisation de toutes les variables d'état
    setState(() {
      _progress = 0.0;
      _messageIndex = 0;
      _isLoading = true;
      _hasError = false;
      _errorMessage = '';
      _weatherData = [];
    });

    // --- 1. Timer de progression : +1% toutes les 100ms ---
    _progressTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _progress = min(_progress + 0.01, 1.0);
      });

      // La jauge est remplie → on passe à la suite
      if (_progress >= 1.0) {
        timer.cancel();
        _onLoadingComplete();
      }
    });

    // --- 2. Timer de messages : change toutes les 3 secondes ---
    _messageTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      setState(() {
        _messageIndex =
            (_messageIndex + 1) % AppConstants.loadingMessages.length;
      });
    });

    // --- 3. Appels API en parallèle ---
    WeatherService()
        .fetchAllCities()
        .then((data) {
          setState(() {
            _weatherData = data;
          });
        })
        .catchError((e) {
          // En cas d'erreur réseau : on stoppe la progression
          _progressTimer?.cancel();
          setState(() {
            _hasError = true;
            _errorMessage = e.toString();
            _isLoading = false;
          });
        });
  }

  /// Appelé quand la jauge atteint 100%.
  void _onLoadingComplete() {
    _messageTimer?.cancel();

    // Si une erreur est déjà affichée, on ne fait rien
    if (_hasError) return;

    // Aucune donnée récupérée → erreur
    if (_weatherData.isEmpty) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Aucune donnée météo récupérée.';
        _isLoading = false;
      });
      return;
    }

    // Succès → navigation vers l'écran des résultats
    setState(() => _isLoading = false);
    Navigator.pushReplacementNamed(context, '/result', arguments: _weatherData);
  }

  // ----------------------------------------------------------
  // BUILD
  // ----------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        // --- Fond gradient sombre ---
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
          ),
        ),
        child: SafeArea(
          child: Center(
            // S'il y a une erreur, on affiche l'écran d'erreur
            // Sinon, on affiche la jauge de chargement
            child: _hasError ? _buildErrorWidget() : _buildLoadingWidget(),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // WIDGET DE CHARGEMENT
  // ----------------------------------------------------------

  /// Construit l'UI de chargement : message + jauge + texte secondaire.
  Widget _buildLoadingWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // --- 1. Message dynamique avec transition douce ---
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.3),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: Text(
            AppConstants.loadingMessages[_messageIndex],
            // Clé unique pour que AnimatedSwitcher détecte le changement
            key: ValueKey<int>(_messageIndex),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // --- 2. Espacement ---
        const SizedBox(height: 40),

        // --- 3. Jauge circulaire ---
        AnimatedGauge(
          progress: _progress,
          progressText: '${(_progress * 100).toInt()}%',
          color: AppColors.primary,
        ),

        // --- 4. Espacement ---
        const SizedBox(height: 40),

        // --- 5. Texte secondaire ou bouton de relance ---
        if (_progress < 1.0)
          Text(
            'Connexion aux serveurs météo...',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),

        if (_progress >= 1.0 && !_hasError)
          ElevatedButton.icon(
            onPressed: _startLoading,
            icon: const Icon(Icons.refresh, color: Colors.white),
            label: const Text(
              'Recommencer',
              style: TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
      ],
    );
  }

  // ----------------------------------------------------------
  // WIDGET D'ERREUR
  // ----------------------------------------------------------

  /// Construit l'UI d'erreur : icône + message + bouton réessayer.
  Widget _buildErrorWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icône nuage barré
          const Icon(Icons.cloud_off, size: 80, color: AppColors.accent),

          const SizedBox(height: 24),

          // Titre de l'erreur
          const Text(
            'Oups ! Une erreur est survenue',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 12),

          // Détail de l'erreur
          Text(
            _errorMessage,
            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Bouton réessayer
          ElevatedButton.icon(
            onPressed: _startLoading,
            icon: const Icon(Icons.refresh, color: Colors.white),
            label: const Text(
              'Réessayer',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
