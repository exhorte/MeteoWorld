# 🌤️ MeteoWorld — Application Météo Flutter

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

## 👥 Membres du groupe

| Prénom | Nom | Rôle |
|:---:|:---|:---|
| **Exhorte** | BABOKA MBOUMBA | 💻 Développeur principal |
| **Ousmane** | Cissé | 🎨 UI/UX & Animations |

---

## 📱 Aperçu du projet

**MeteoWorld** est une application mobile météo moderne et interactive conçue dans le cadre d'un projet universitaire de Génie Logiciel. Elle permet de consulter les conditions météorologiques en temps réel pour une sélection de villes grâce à des appels asynchrones vers l'API OpenWeatherMap, le tout au sein d'une interface utilisateur riche en animations et optimisée pour l'expérience utilisateur (UX).

---

## ✨ Fonctionnalités

- 🎬 **Écran d'accueil animé** : Animations d'entrée (Fade & Scale) sur l'interface d'accueil.
- ⏳ **Jauge de progression circulaire** : Un widget Canvas personnalisé pour afficher l'avancement du chargement des données de manière fluide.
- 🌍 **Appels API météo pour 5 villes** : Récupération simultanée et asynchrone (Future.wait) des données météo en temps réel.
- 💬 **Messages dynamiques rotatifs** : Affichage de phrases de patientation pendant le chargement (ex: "Mesure de la pression atmosphérique...").
- 📊 **Tableau interactif des résultats** : Présentation sous forme de cartes alternées apparaissant en cascade.
- 🗺️ **Page détail avec Google Maps** : Affichage d'une carte centrée sur la localisation exacte de la ville sélectionnée.
- 🌓 **Mode sombre / clair** : Basculement dynamique du thème global de l'application via `Provider`.
- ⚠️ **Gestion des erreurs avec retry** : Interfaces claires en cas d'erreur réseau ou API, permettant de réessayer facilement le chargement.

---

## 🏗️ Architecture du projet

L'application suit une arborescence claire pour séparer la logique, l'UI et le paramétrage :

```text
lib/
├── core/
│   ├── constants.dart      # Valeurs constantes, couleurs, URL API, clés
│   └── theme.dart          # Définition des thèmes (Dark/Light) et ThemeNotifier
├── models/
│   └── weather_model.dart  # Modèle de données (parsing JSON depuis l'API)
├── screens/
│   ├── city_detail_screen.dart # Écran détaillé avec Google Maps & métriques
│   ├── home_screen.dart        # Écran d'accueil avec toggle de thème
│   ├── loading_screen.dart     # Écran de chargement complexe (jauge, timers, requêtes)
│   └── result_screen.dart      # Affichage en liste de l'ensemble des résultats
├── services/
│   └── weather_service.dart    # Service d'appel réseau (http) pour OpenWeatherMap
├── widgets/
│   ├── animated_gauge.dart     # CustomPainter pour la jauge radiale animée
│   └── weather_table.dart      # Liste animée avec cartes météorologiques (Hero animation)
└── main.dart                   # Point d'entrée de l'application, config routes et providers
```

---

## 🚀 Installation & Lancement

Prérequis : Avoir [Flutter SDK](https://docs.flutter.dev/get-started/install) installé sur sa machine.

```bash
# Cloner le dépôt
git clone [lien_du_depot_github_ici]

# Se déplacer dans le répertoire du projet
cd meteo_app

# Récupérer les dépendances
flutter pub get

# Lancer l'application sur un émulateur ou appareil connecté
flutter run
```

---

## 🔑 Configuration API

L'application utilise l'API météo d'OpenWeatherMap pour fonctionner.

1. Créez un compte gratuit sur [OpenWeatherMap](https://openweathermap.org/api).
2. Récupérez votre clé API (API Key).
3. Ouvrez le fichier `lib/core/constants.dart`.
4. Remplacez la variable `apiKey` par votre propre clé :
   ```dart
   static const String apiKey = 'VOTRE_CLE_API_ICI';
   ```
*(Note : Assurez-vous également d'avoir une clé Google Maps API valide dans l'`AndroidManifest.xml` si vous souhaitez tester vos propres clés de cartographie).*

---

## 🛠️ Technologies utilisées

| Technologie | Usage |
|:---|:---|
| **Flutter / Dart** | Framework Frontend multiplateforme et langage de développement. |
| **HTTP (`http`)** | Package pour réaliser les requêtes REST GET asynchrones. |
| **Provider** | Gestion de l'état global et injection de dépendances (gestion du basculement de thème). |
| **Google Maps Flutter** | Intégration de la cartographie native de Google. |
| **Animations Natives** | AnimationControllers, Tweens, Hero, CustomPaint pour des interfaces fluides. |

---

## 📸 Screenshots

### Accueil et Chargement
| Accueil (Dark) | Accueil (Light) | Chargement |
|:---:|:---:|:---:|
| <img src="assets/images/Accueil-dark.jpg" width="250"> | <img src="assets/images/Accueil-white.jpg" width="250"> | <img src="assets/images/Loading.jpg" width="250"> |

### Résultats et Détails
| Résultats | Détails (Haut) | Détails (Carte) |
|:---:|:---:|:---:|
| <img src="assets/images/Results.jpg" width="250"> | <img src="assets/images/Details-map1.jpg" width="250"> | <img src="assets/images/Details-map2.jpg" width="250"> |

---

## 📄 Licence

**Projet éducatif** — L3 GL ISI 2026. Réalisé dans le cadre universitaire.
