import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../utils/logger.dart';

/// Service de navigation centralisé
/// Responsabilité : Gestion centralisée de la navigation avec logging et validation
class NavigationService extends GetxService {
  // Historique de navigation pour debug
  final RxList<String> _navigationHistory = <String>[].obs;
  
  /// Obtient l'historique de navigation
  List<String> get navigationHistory => _navigationHistory.toList();
  
  /// Navigue vers une route avec validation
  Future<T?> toNamed<T>(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) async {
    try {
      if (!AppRoutes.isValidRoute(routeName)) {
        Logger.warning('Invalid route: $routeName');
        return null;
      }
      
      Logger.info('Navigating to: $routeName');
      _addToHistory(routeName);
      
      return await Get.toNamed<T>(
        routeName,
        arguments: arguments,
        parameters: parameters,
      );
    } catch (e) {
      Logger.error('Navigation error to $routeName: $e');
      return null;
    }
  }
  
  /// Navigue et remplace la route actuelle
  Future<T?> offNamed<T>(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) async {
    try {
      if (!AppRoutes.isValidRoute(routeName)) {
        Logger.warning('Invalid route: $routeName');
        return null;
      }
      
      Logger.info('Replacing current route with: $routeName');
      _addToHistory(routeName);
      
      return await Get.offNamed<T>(
        routeName,
        arguments: arguments,
        parameters: parameters,
      );
    } catch (e) {
      Logger.error('Navigation error to $routeName: $e');
      return null;
    }
  }
  
  /// Navigue et supprime toutes les routes précédentes
  Future<T?> offAllNamed<T>(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) async {
    try {
      if (!AppRoutes.isValidRoute(routeName)) {
        Logger.warning('Invalid route: $routeName');
        return null;
      }
      
      Logger.info('Clearing stack and navigating to: $routeName');
      _clearHistory();
      _addToHistory(routeName);
      
      return await Get.offAllNamed<T>(
        routeName,
        arguments: arguments,
        parameters: parameters,
      );
    } catch (e) {
      Logger.error('Navigation error to $routeName: $e');
      return null;
    }
  }
  
  /// Retour en arrière
  void back<T>({T? result}) {
    try {
      Logger.info('Navigating back');
      if (_navigationHistory.isNotEmpty) {
        _navigationHistory.removeLast();
      }
      Get.back<T>(result: result);
    } catch (e) {
      Logger.error('Back navigation error: $e');
    }
  }
  
  /// Retour jusqu'à une route spécifique
  void backUntil(String routeName) {
    try {
      if (!AppRoutes.isValidRoute(routeName)) {
        Logger.warning('Invalid route for backUntil: $routeName');
        return;
      }
      
      Logger.info('Navigating back until: $routeName');
      Get.until((route) => route.settings.name == routeName);
      
      // Nettoyer l'historique
      final index = _navigationHistory.lastIndexOf(routeName);
      if (index != -1) {
        _navigationHistory.removeRange(index + 1, _navigationHistory.length);
      }
    } catch (e) {
      Logger.error('BackUntil navigation error: $e');
    }
  }
  
  /// Navigation vers l'accueil
  Future<void> toHome() async {
    await offAllNamed(AppRoutes.home);
  }
  
  /// Navigation vers la navigation principale
  Future<void> toMainNavigation({int initialIndex = 0}) async {
    await offAllNamed(
      AppRoutes.mainNavigation,
      arguments: {'initialIndex': initialIndex},
    );
  }
  
  /// Navigation vers l'identification
  Future<void> toIdentification({String? imagePath}) async {
    await toNamed(
      AppRoutes.identification,
      arguments: {'imagePath': imagePath},
    );
  }
  
  /// Navigation vers les résultats d'identification
  Future<void> toIdentificationResult({dynamic result}) async {
    await toNamed(
      AppRoutes.identificationResult,
      arguments: {'result': result},
    );
  }
  
  /// Navigation vers "aucun insecte détecté"
  Future<void> toNoInsectDetected({
    required String imagePath,
    required String message,
  }) async {
    await toNamed(
      AppRoutes.noInsectDetected,
      arguments: {
        'imagePath': imagePath,
        'message': message,
      },
    );
  }
  
  /// Navigation vers les paramètres
  Future<void> toSettings() async {
    await toNamed(AppRoutes.settings);
  }
  
  /// Navigation vers le paywall
  Future<void> toPaywall() async {
    await toNamed(AppRoutes.paywall);
  }
  
  /// Obtient la route actuelle
  String? get currentRoute {
    return Get.currentRoute;
  }
  
  /// Vérifie si on peut revenir en arrière
  bool get canGoBack {
    return Get.key.currentState?.canPop() ?? false;
  }
  
  /// Obtient le nombre de routes dans la pile
  int get routeStackSize {
    return _navigationHistory.length;
  }
  
  /// Efface l'historique de navigation
  void clearHistory() {
    _clearHistory();
    Logger.info('Navigation history cleared');
  }
  
  // Méthodes privées
  
  void _addToHistory(String routeName) {
    _navigationHistory.add(routeName);
    // Limiter l'historique à 50 entrées
    if (_navigationHistory.length > 50) {
      _navigationHistory.removeAt(0);
    }
  }
  
  void _clearHistory() {
    _navigationHistory.clear();
  }
  
  /// Obtient des statistiques de navigation pour debug
  Map<String, dynamic> getNavigationStats() {
    final routeCounts = <String, int>{};
    for (final route in _navigationHistory) {
      routeCounts[route] = (routeCounts[route] ?? 0) + 1;
    }
    
    return {
      'current_route': currentRoute,
      'history_size': _navigationHistory.length,
      'can_go_back': canGoBack,
      'route_counts': routeCounts,
      'last_routes': _navigationHistory.take(10).toList(),
    };
  }
}
