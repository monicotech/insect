import 'package:get/get.dart';
import '../library_service.dart';
import '../../models/insect_model.dart';
import '../../models/collection_model.dart';
import '../../../core/utils/logger.dart';

/// Service centralisé pour la gestion des données
/// Responsabilité : Coordination de tous les services de données (base de données, stockage, etc.)
class DataService extends GetxController {
  late final LibraryService _libraryService;

  // États observables
  final RxBool isInitialized = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
  }

  /// Initialise tous les services de données
  Future<void> _initializeServices() async {
    try {
      _libraryService = Get.find<LibraryService>();

      isInitialized.value = true;
      Logger.info('DataService initialized successfully');
    } catch (e) {
      Logger.error('Error initializing DataService: $e');
      errorMessage.value = 'Erreur d\'initialisation des services de données';
    }
  }

  // ========== GESTION DE L'HISTORIQUE ==========

  /// Récupère l'historique des insectes
  Future<List<InsectModel>> getHistory() async {
    try {
      return await _libraryService.getHistory();
    } catch (e) {
      Logger.error('Error getting history: $e');
      errorMessage.value = 'Erreur lors de la récupération de l\'historique';
      return [];
    }
  }

  /// Ajoute un insecte à l'historique
  Future<bool> addToHistory(InsectModel insect) async {
    try {
      await _libraryService.addToHistory(insect);
      return true;
    } catch (e) {
      Logger.error('Error adding to history: $e');
      errorMessage.value = 'Erreur lors de l\'ajout à l\'historique';
      return false;
    }
  }

  /// Supprime un insecte de l'historique
  Future<bool> removeFromHistory(String insectId) async {
    try {
      await _libraryService.removeFromHistory(insectId);
      return true;
    } catch (e) {
      Logger.error('Error removing from history: $e');
      errorMessage.value = 'Erreur lors de la suppression de l\'historique';
      return false;
    }
  }

  /// Recherche dans l'historique
  Future<List<InsectModel>> searchHistory(String query) async {
    try {
      return await _libraryService.searchHistory(query);
    } catch (e) {
      Logger.error('Error searching history: $e');
      errorMessage.value = 'Erreur lors de la recherche';
      return [];
    }
  }

  // ========== GESTION DES COLLECTIONS ==========

  /// Récupère toutes les collections
  Future<List<CollectionModel>> getCollections() async {
    try {
      return await _libraryService.getCollections();
    } catch (e) {
      Logger.error('Error getting collections: $e');
      errorMessage.value = 'Erreur lors de la récupération des collections';
      return [];
    }
  }

  /// Crée une nouvelle collection
  Future<bool> createCollection(String name, String description) async {
    try {
      await _libraryService.createCollection(name, description);
      return true;
    } catch (e) {
      Logger.error('Error creating collection: $e');
      errorMessage.value = 'Erreur lors de la création de la collection';
      return false;
    }
  }

  /// Efface les erreurs
  void clearError() {
    errorMessage.value = '';
  }

  /// Ferme tous les services
  Future<void> close() async {
    try {
      await _libraryService.close();
      Logger.info('DataService closed successfully');
    } catch (e) {
      Logger.error('Error closing DataService: $e');
    }
  }
}
