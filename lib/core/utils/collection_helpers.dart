import 'dart:async';
import 'package:flutter/services.dart';

/// Utilitaires pour la fonctionnalité Collections
class CollectionHelpers {
  CollectionHelpers._();

  /// Formate le nombre d'insectes pour l'affichage
  static String formatCount(int count) {
    if (count == 0) return 'Aucun insecte';
    if (count == 1) return '1 insecte';
    return '$count insectes';
  }

  /// Met en forme la première lettre en majuscule
  static String capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  /// Génère un feedback haptique léger
  static void lightHaptic() {
    HapticFeedback.lightImpact();
  }

  /// Génère un feedback haptique de sélection
  static void selectionHaptic() {
    HapticFeedback.selectionClick();
  }

  /// Génère un feedback haptique de succès
  static void successHaptic() {
    HapticFeedback.mediumImpact();
  }

  /// Génère un feedback haptique d'erreur
  static void errorHaptic() {
    HapticFeedback.heavyImpact();
  }
}

/// Classe pour gérer le debounce des recherches
class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({required this.milliseconds});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

/// Messages d'interface utilisateur en français
class CollectionMessages {
  CollectionMessages._();

  // Messages de succès
  static const String addedToCollection = 'Ajouté à';
  static const String insectsAddedToCollection = 'insectes ajoutés à';
  static const String collectionCreated = 'Collection créée';
  static const String success = 'Réussi !';

  // Messages d'erreur
  static const String cannotAdd = 'Impossible d\'ajouter';
  static const String tryAgain = 'Réessaie';
  static const String error = 'Erreur';
  static const String noCollections = 'Aucune collection';

  // Actions
  static const String addTo = 'Ajouter à...';
  static const String createCollection = 'Créer une collection';
  static const String newCollection = 'Nouvelle collection';
  static const String search = 'Rechercher...';
  static const String cancel = 'Annuler';
  static const String create = 'Créer';
  static const String add = 'Ajouter';

  // Suggestions
  static const String suggestions = '✨ Suggestions';
  static const String myFindings = 'Mes trouvailles';
  static const String favorites = 'Favoris';
  static const String recent = 'Récents';

  // Empty states
  static const String noCollectionsFound = 'Aucune collection trouvée';
  static const String createFirstCollection = 'Créer votre première collection';
  static const String searchOrCreate = 'Recherchez ou créez une nouvelle collection';

  /// Génère un message de succès pour l'ajout d'un insecte
  static String singleInsectAdded(String collectionName) {
    return '$addedToCollection $collectionName';
  }

  /// Génère un message de succès pour l'ajout de plusieurs insectes
  static String multipleInsectsAdded(int count, String collectionName) {
    return '$count $insectsAddedToCollection $collectionName';
  }

  /// Génère un message pour créer une collection avec un nom spécifique
  static String createCollectionWithName(String name) {
    return 'Créer "$name"';
  }
}

/// Extensions utiles pour les collections
extension CollectionExtensions on String {
  /// Vérifie si la chaîne contient un terme de recherche (insensible à la casse)
  bool containsIgnoreCase(String searchTerm) {
    return toLowerCase().contains(searchTerm.toLowerCase());
  }

  /// Tronque le texte à une longueur maximale avec des points de suspension
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - 3)}...';
  }
}

/// Constantes pour les animations et transitions
class CollectionAnimations {
  CollectionAnimations._();

  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);

  static const Duration debounceDelay = Duration(milliseconds: 300);
  static const Duration snackbarDuration = Duration(seconds: 2);
}
