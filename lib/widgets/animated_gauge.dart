import 'dart:math';

import 'package:flutter/material.dart';

// ============================================================
// WIDGET — JAUGE ANIMÉE CIRCULAIRE
// ============================================================

/// Affiche une jauge circulaire avec un arc de progression.
///
/// Utilisé sur l'écran de chargement pour montrer l'avancement
/// de la récupération des données météo.
///
/// Paramètres :
/// - [progress] : valeur entre 0.0 et 1.0 (0% à 100%)
/// - [progressText] : texte affiché au centre (ex : "47%")
/// - [color] : couleur de l'arc de progression
class AnimatedGauge extends StatelessWidget {
  /// Progression actuelle (0.0 → 1.0)
  final double progress;

  /// Texte affiché au centre de la jauge (ex : "47%")
  final String progressText;

  /// Couleur de l'arc de progression
  final Color color;

  const AnimatedGauge({
    super.key,
    required this.progress,
    required this.progressText,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // -------- Arc de progression (CustomPaint) --------
          CustomPaint(
            size: const Size(200, 200),
            painter: GaugePainter(progress: progress, color: color),
          ),

          // -------- Texte central --------
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pourcentage principal
              Text(
                progressText,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              // Libellé sous le pourcentage
              Text(
                'chargement',
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================
// CUSTOM PAINTER — DESSIN DE LA JAUGE
// ============================================================

/// Dessine deux arcs de cercle :
/// 1. Un arc de fond gris semi-transparent (360°)
/// 2. Un arc de progression coloré (proportionnel à [progress])
class GaugePainter extends CustomPainter {
  /// Progression actuelle (0.0 → 1.0)
  final double progress;

  /// Couleur de l'arc de progression
  final Color color;

  GaugePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // Épaisseur du trait de la jauge
    const double strokeWidth = 16;

    // Centre et rayon du cercle
    // On soustrait strokeWidth/2 pour que l'arc reste dans les limites
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Rectangle englobant dans lequel l'arc sera dessiné
    final rect = Rect.fromCircle(center: center, radius: radius);

    // ----------------------------------------------------------
    // 1. ARC DE FOND (cercle complet, gris semi-transparent)
    // ----------------------------------------------------------
    final backgroundPaint = Paint()
      ..color = Colors.grey
          .withValues(alpha: 0.2) // Gris léger
      ..style = PaintingStyle
          .stroke // Trait (pas de remplissage)
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round; // Extrémités arrondies

    // drawArc(rect, startAngle, sweepAngle, useCenter, paint)
    //   - rect : rectangle englobant le cercle
    //   - startAngle : angle de départ en radians (0 = droite, -pi/2 = haut)
    //   - sweepAngle : angle balayé (2*pi = cercle complet)
    //   - useCenter : false = arc simple, true = secteur (camembert)
    canvas.drawArc(
      rect,
      -pi / 2, // Départ en haut
      2 * pi, // Cercle complet (360°)
      false, // Arc simple (pas de secteur)
      backgroundPaint,
    );

    // ----------------------------------------------------------
    // 2. ARC DE PROGRESSION (partiel, coloré)
    // ----------------------------------------------------------
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // L'angle balayé est proportionnel à la progression
    // progress = 1.0 → sweepAngle = 2*pi (cercle complet)
    final sweepAngle = 2 * pi * progress;

    canvas.drawArc(
      rect,
      -pi / 2, // Départ en haut (12h)
      sweepAngle, // Angle proportionnel à la progression
      false,
      progressPaint,
    );
  }

  /// Indique si le painter doit être redessiné.
  /// On redessine uniquement si la progression ou la couleur change.
  @override
  bool shouldRepaint(GaugePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
