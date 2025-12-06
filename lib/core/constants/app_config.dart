/// Application configuration constants
class AppConfig {
  // Private constructor to prevent instantiation
  AppConfig._();

  // App Information
  static const String appName = 'Bug ID';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Identifiez les insectes avec l\'IA';

  // API Configuration
  static const String baseApiUrl = 'https://api.openai.com/v1';
  static const int apiTimeoutSeconds = 30;
  static const int maxRetryAttempts = 3;

  // Firebase Configuration
  static const String firebaseProjectId = 'insect-id-app';
  static const Duration remoteConfigCacheExpiration = Duration(hours: 1);
  static const Duration remoteConfigFetchTimeout = Duration(seconds: 10);

  // Storage Configuration
  static const String historyStorageKey = 'insect_history';
  static const String collectionsStorageKey = 'insect_collections';
  static const String settingsStorageKey = 'app_settings';
  static const String onboardingStorageKey = 'onboarding_completed';
  static const String cacheStorageKey = 'app_cache';

  // Camera Configuration
  static const int maxImageSizeBytes = 5 * 1024 * 1024; // 5MB
  static const double imageQuality = 0.8;
  static const int imageMaxWidth = 1920;
  static const int imageMaxHeight = 1080;

  // UI Configuration
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
  
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double defaultBorderRadius = 12.0;
  static const double largeBorderRadius = 20.0;
  static const double smallBorderRadius = 8.0;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache Configuration
  static const Duration defaultCacheDuration = Duration(hours: 24);
  static const Duration shortCacheDuration = Duration(hours: 1);
  static const Duration longCacheDuration = Duration(days: 7);

  // Feature Flags
  static const bool enableDebugMode = true;
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;
  static const bool enableOfflineMode = true;

  // Limits
  static const int maxHistoryItems = 1000;
  static const int maxCollections = 50;
  static const int maxInsectsPerCollection = 200;
  static const int maxSearchResults = 100;

  // Error Messages
  static const String genericErrorMessage = 'Une erreur inattendue s\'est produite';
  static const String networkErrorMessage = 'Erreur de connexion réseau';
  static const String timeoutErrorMessage = 'Délai d\'attente dépassé';
  static const String permissionDeniedMessage = 'Permission refusée';
  static const String cameraErrorMessage = 'Erreur de caméra';
  static const String identificationErrorMessage = 'Erreur lors de l\'identification';

  // Success Messages
  static const String identificationSuccessMessage = 'Insecte identifié avec succès';
  static const String saveSuccessMessage = 'Sauvegardé avec succès';
  static const String deleteSuccessMessage = 'Supprimé avec succès';
  static const String updateSuccessMessage = 'Mis à jour avec succès';

  // Validation
  static const int minCollectionNameLength = 1;
  static const int maxCollectionNameLength = 50;
  static const int maxCollectionDescriptionLength = 200;
  static const int minSearchQueryLength = 2;
  static const int maxSearchQueryLength = 100;

  // Development
  static const bool isProduction = bool.fromEnvironment('dart.vm.product');
  static const String logLevel = isProduction ? 'ERROR' : 'DEBUG';
}
