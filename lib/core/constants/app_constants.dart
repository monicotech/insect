import 'package:flutter/material.dart';

/// Application-wide constants
class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  // App Information
  static const String appName = 'Bug ID';
  static const String appVersion = '1.0.0';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double defaultBorderRadius = 12.0;
  static const double largeBorderRadius = 20.0;
  static const double smallBorderRadius = 8.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 1000);

  // Camera Constants
  static const double cameraPreviewBorderRadius = 20.0;
  static const double cameraPreviewBorderWidth = 2.0;
  static const double captureButtonSize = 80.0;
  static const double controlButtonSize = 72.0;

  // Error Messages
  static const String cameraPermissionDenied = 'Permission d\'accès à la caméra refusée';
  static const String cameraInitializationFailed = 'Impossible d\'initialiser la caméra';
  static const String noInsectDetected = 'Aucun insecte détecté dans cette image. Veuillez prendre une photo claire d\'un insecte.';
  static const String identificationError = 'Erreur lors de l\'identification';
  static const String networkError = 'Erreur de connexion réseau';

  // Success Messages
  static const String identificationSuccess = 'Insecte identifié avec succès';
  static const String addedToHistory = 'Ajouté à l\'historique';
  static const String addedToCollection = 'Ajouté à la collection';

  // Photography Tips
  static const List<TipData> photographyTips = [
    TipData(
      icon: Icons.wb_sunny,
      title: 'Éclairage naturel',
      description: 'Utilisez la lumière du jour pour de meilleurs résultats',
      color: Colors.orange,
    ),
    TipData(
      icon: Icons.center_focus_strong,
      title: 'Mise au point',
      description: 'Assurez-vous que l\'insecte est net et bien visible',
      color: Colors.blue,
    ),
    TipData(
      icon: Icons.zoom_in,
      title: 'Distance optimale',
      description: 'Rapprochez-vous suffisamment pour voir les détails',
      color: Colors.green,
    ),
    TipData(
      icon: Icons.straighten,
      title: 'Stabilité',
      description: 'Tenez fermement votre téléphone pour éviter le flou',
      color: Colors.purple,
    ),
  ];

  // Storage Keys
  static const String historyStorageKey = 'insect_history';
  static const String collectionsStorageKey = 'insect_collections';
  static const String settingsStorageKey = 'app_settings';
  static const String onboardingStorageKey = 'onboarding_completed';
}

/// Data class for photography tips
class TipData {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const TipData({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}
