import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../core/theme.dart';

// ============================================================
// ÉCRAN D'ACCUEIL — HOME SCREEN
// ============================================================

/// Écran d'accueil de l'application MeteoWorld.
///
/// Affiche un titre animé, une icône météo avec effet de scale/fade,
/// et un bouton CTA pour lancer le chargement des données.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  // --- Contrôleur d'animation ---
  late final AnimationController _animController;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Initialisation de l'animation (durée : 1.5s, courbe élastique)
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Animation de mise à l'échelle avec effet rebond
    _scaleAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.elasticOut,
    );

    // Animation d'opacité (fade in)
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeIn,
    );

    // Lancement de l'animation au chargement
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // On écoute le ThemeNotifier pour le toggle sombre/clair
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, _) {
        final isDark = themeNotifier.isDark;

        return Scaffold(
          // Fond transparent pour laisser voir le gradient
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,

          // --- APPBAR transparente ---
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            actions: [
              // Bouton toggle thème (soleil ↔ lune)
              IconButton(
                icon: Icon(
                  isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                  color: isDark ? AppColors.warning : Colors.indigo,
                  size: 28,
                ),
                tooltip: isDark ? 'Mode clair' : 'Mode sombre',
                onPressed: () => themeNotifier.toggleTheme(),
              ),
            ],
          ),

          // --- BODY avec Stack (gradient + contenu) ---
          body: Stack(
            children: [
              // -------- Fond gradient --------
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: isDark
                        ? const [
                            Color(0xFF1A1A2E),
                            Color(0xFF16213E),
                            Color(0xFF0F3460),
                          ]
                        : const [
                            Color(0xFFE3F2FD),
                            Color(0xFFF8F9FA),
                            Color(0xFFFFFFFF),
                          ],
                  ),
                ),
              ),

              // -------- Contenu centré --------
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // --- a) Icône météo animée ---
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: FadeTransition(
                            opacity: _fadeAnimation,
                            child: Icon(
                              Icons.wb_sunny_rounded,
                              size: 100,
                              color: isDark
                                  ? AppColors.warning
                                  : const Color(0xFFFFA726),
                            ),
                          ),
                        ),

                        // --- b) Espacement ---
                        const SizedBox(height: 40),

                        // --- c) Titre principal ---
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Text(
                            'MeteoWorld 🌍',
                            style: TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? Colors.white
                                  : AppColors.light.text,
                              letterSpacing: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        // --- d) Sous-titre ---
                        const SizedBox(height: 12),
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Text(
                            'Météo en temps réel pour 5 grandes villes',
                            style: TextStyle(
                              fontSize: 16,
                              color: isDark
                                  ? AppColors.textSecondary
                                  : AppColors.light.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        // --- e) Espacement ---
                        const SizedBox(height: 60),

                        // --- f) Bouton CTA ---
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pushNamed(context, '/loading');
                            },
                            icon: const Icon(
                              Icons.rocket_launch,
                              color: Colors.white,
                              size: 22,
                            ),
                            label: const Text(
                              'Découvrir la météo',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE94560),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 18,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 8,
                              shadowColor: const Color(
                                0xFFE94560,
                              ).withValues(alpha: 0.5),
                            ),
                          ),
                        ),

                        // --- g) Espacement ---
                        const SizedBox(height: 20),

                        // --- h) Version ---
                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Text(
                            'v1.0 — L3 Génie Logiciel ISI',
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? Colors.grey[600]
                                  : Colors.grey[500],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
