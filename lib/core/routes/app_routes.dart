/// Définition centralisée des routes de l'application
/// Responsabilité : Gestion centralisée de toutes les routes
class AppRoutes {
  // Routes principales
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String mainNavigation = '/main';

  // Routes d'identification
  static const String camera = '/camera';
  static const String photoPreview = '/photo-preview';
  static const String identification = '/identification';
  static const String identificationResult = '/identification-result';
  static const String noInsectDetected = '/no-insect-detected';

  // Routes de découverte
  static const String discover = '/discover';
  static const String discoverDetail = '/discover-detail';
  static const String articleDetail = '/article-detail';
  static const String insectDetail = '/insect-detail';

  // Routes de bibliothèque
  static const String library = '/library';
  static const String collections = '/collections';
  static const String collectionDetail = '/collection-detail';
  static const String history = '/history';

  // Routes de paramètres
  static const String settings = '/settings';
  static const String simpleSettings = '/simple-settings';
  static const String languageSelection = '/language-selection';
  static const String configDebug = '/config-debug';

  // Routes de paywall
  static const String paywall = '/paywall';

  // Routes d'erreur
  static const String notFound = '/not-found';

  /// Obtient toutes les routes définies
  static List<String> get allRoutes => [
    splash,
    onboarding,
    home,
    mainNavigation,
    camera,
    photoPreview,
    identification,
    identificationResult,
    noInsectDetected,
    discover,
    discoverDetail,
    articleDetail,
    insectDetail,
    library,
    collections,
    collectionDetail,
    history,
    settings,
    simpleSettings,
    languageSelection,
    configDebug,
    paywall,
    notFound,
  ];

  /// Vérifie si une route existe
  static bool isValidRoute(String route) {
    return allRoutes.contains(route);
  }

  /// Obtient le nom d'affichage d'une route
  static String getDisplayName(String route) {
    switch (route) {
      case splash:
        return 'Écran de démarrage';
      case onboarding:
        return 'Présentation';
      case home:
        return 'Accueil';
      case mainNavigation:
        return 'Navigation principale';
      case camera:
        return 'Caméra';
      case photoPreview:
        return 'Aperçu photo';
      case identification:
        return 'Identification';
      case identificationResult:
        return 'Résultat d\'identification';
      case noInsectDetected:
        return 'Aucun insecte détecté';
      case discover:
        return 'Découvrir';
      case discoverDetail:
        return 'Détail découverte';
      case articleDetail:
        return 'Détail article';
      case insectDetail:
        return 'Détail insecte';
      case library:
        return 'Bibliothèque';
      case collections:
        return 'Collections';
      case collectionDetail:
        return 'Détail collection';
      case history:
        return 'Historique';
      case settings:
        return 'Paramètres';
      case simpleSettings:
        return 'Paramètres simples';
      case languageSelection:
        return 'Sélection de langue';
      case configDebug:
        return 'Configuration debug';
      case paywall:
        return 'Abonnement';
      case notFound:
        return 'Page non trouvée';
      default:
        return 'Inconnu';
    }
  }
}
