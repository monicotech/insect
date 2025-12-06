import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/insect_model.dart';
import '../models/collection_model.dart';
import 'persistent_library_service.dart';
import '../../core/utils/logger.dart';

class LibraryService {
  static const String _historyKey = 'insect_history';
  static const String _collectionsKey = 'insect_collections';

  // Service persistant pour la nouvelle logique
  late final PersistentLibraryService _persistentService;
  bool _isInitialized = false;

  /// Initialise le service
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      _persistentService = PersistentLibraryService();
      await _persistentService.init();

      // Migration des données existantes si nécessaire
      await _migrateExistingData();

      _isInitialized = true;
      Logger.info('✅ LibraryService initialisé avec persistance');
    } catch (e) {
      Logger.error('❌ Erreur lors de l\'initialisation du LibraryService: $e');
      rethrow;
    }
  }

  /// S'assure que le service est initialisé
  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await init();
    }
  }

  /// Migre les données existantes de SharedPreferences vers SQLite
  Future<void> _migrateExistingData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? historyJson = prefs.getString(_historyKey);

      if (historyJson != null) {
        Logger.info('🔄 Migration des données existantes vers SQLite');

        final List<dynamic> historyList = jsonDecode(historyJson);
        final existingInsects = historyList
            .map((json) => InsectModel.fromJson(json))
            .toList();

        // Migrer chaque insecte vers le nouveau système
        for (final insect in existingInsects) {
          await _persistentService.addToHistory(insect);
        }

        // Supprimer les anciennes données après migration réussie
        await prefs.remove(_historyKey);

        Logger.info(
          '✅ Migration terminée: ${existingInsects.length} insectes migrés',
        );
      }

      // Migration des collections si nécessaire
      final String? collectionsJson = prefs.getString(_collectionsKey);
      if (collectionsJson != null) {
        // Ici on pourrait migrer les collections aussi
        await prefs.remove(_collectionsKey);
      }
    } catch (e) {
      Logger.warning('⚠️ Erreur lors de la migration: $e');
      // Ne pas faire échouer l'initialisation pour une erreur de migration
    }
  }

  // ========== HISTORIQUE ==========

  /// Récupère l'historique des insectes identifiés
  Future<List<InsectModel>> getHistory() async {
    await _ensureInitialized();
    return await _persistentService.getHistory();
  }

  /// Ajoute un insecte à l'historique
  Future<void> addToHistory(InsectModel insect) async {
    await _ensureInitialized();
    await _persistentService.addToHistory(insect);
  }

  /// Supprime un insecte de l'historique
  Future<void> removeFromHistory(String insectId) async {
    await _ensureInitialized();
    await _persistentService.removeFromHistory(insectId);
  }

  /// Vide l'historique
  Future<void> clearHistory() async {
    await _ensureInitialized();
    await _persistentService.clearHistory();
  }

  /// Recherche dans l'historique
  Future<List<InsectModel>> searchHistory(String query) async {
    await _ensureInitialized();
    return await _persistentService.searchInsects(query);
  }

  // ========== COLLECTIONS ==========

  /// Récupère toutes les collections
  Future<List<CollectionModel>> getCollections() async {
    await _ensureInitialized();
    return await _persistentService.getCollections();
  }

  /// Crée une nouvelle collection
  Future<void> createCollection(String name, String description) async {
    await _ensureInitialized();
    await _persistentService.createCollection(name, description);
  }

  /// Supprime une collection
  Future<void> deleteCollection(String collectionId) async {
    await _ensureInitialized();
    await _persistentService.deleteCollection(collectionId);
  }

  /// Ajoute un insecte à une collection
  Future<void> addInsectToCollection(
    String collectionId,
    String insectId,
  ) async {
    await _ensureInitialized();
    await _persistentService.addInsectToCollection(collectionId, insectId);
  }

  /// Supprime un insecte d'une collection
  Future<void> removeInsectFromCollection(
    String collectionId,
    String insectId,
  ) async {
    await _ensureInitialized();
    await _persistentService.removeInsectFromCollection(collectionId, insectId);
  }

  /// Récupère les insectes d'une collection spécifique
  Future<List<InsectModel>> getInsectsInCollection(String collectionId) async {
    await _ensureInitialized();

    try {
      final collections = await _persistentService.getCollections();
      final collection = collections.firstWhere(
        (c) => c.id == collectionId,
        orElse: () => CollectionModel(
          id: '',
          name: '',
          description: '',
          createdAt: DateTime.now(),
          insectIds: [],
        ),
      );

      if (collection.id.isEmpty) return [];

      final history = await _persistentService.getHistory();
      return history
          .where((insect) => collection.insectIds.contains(insect.id))
          .toList();
    } catch (e) {
      Logger.error(
        '❌ Erreur lors de la récupération des insectes de la collection: $e',
      );
      return [];
    }
  }

  /// Vérifie si un insecte est dans une collection
  Future<bool> isInsectInCollection(
    String collectionId,
    String insectId,
  ) async {
    await _ensureInitialized();

    try {
      final collections = await _persistentService.getCollections();
      final collection = collections.firstWhere(
        (c) => c.id == collectionId,
        orElse: () => CollectionModel(
          id: '',
          name: '',
          description: '',
          createdAt: DateTime.now(),
          insectIds: [],
        ),
      );

      return collection.insectIds.contains(insectId);
    } catch (e) {
      Logger.error('❌ Erreur lors de la vérification de la collection: $e');
      return false;
    }
  }

  /// Ferme le service
  Future<void> close() async {
    if (_isInitialized) {
      await _persistentService.close();
      _isInitialized = false;
    }
  }
}
