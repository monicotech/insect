import 'package:get/get.dart';
import '../data/models/insect_model.dart';
import '../data/models/collection_model.dart';
import '../data/repositories/insect_repository.dart';
import '../core/utils/logger.dart';

class LibraryController extends GetxController {
  late InsectRepository _insectRepository;

  // Observable lists
  final RxList<InsectModel> history = <InsectModel>[].obs;
  final RxList<CollectionModel> collections = <CollectionModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _insectRepository = Get.find<InsectRepository>();
    loadData();
  }

  /// Charge toutes les données (historique + collections)
  Future<void> loadData() async {
    isLoading.value = true;
    try {
      await Future.wait([loadHistory(), loadCollections()]);
    } catch (e) {
      // Error handling without snackbar
    } finally {
      isLoading.value = false;
    }
  }

  /// Charge l'historique
  Future<void> loadHistory() async {
    try {
      final historyData = await _insectRepository.getHistory();
      history.assignAll(historyData);
    } catch (e) {
      Logger.error(
        'Erreur lors du chargement de l\'historique',
        tag: 'LibraryController',
        error: e,
      );
    }
  }

  /// Charge les collections
  Future<void> loadCollections() async {
    try {
      final collectionsData = await _insectRepository.getCollections();
      collections.assignAll(collectionsData);
    } catch (e) {
      Logger.error(
        'Erreur lors du chargement des collections',
        tag: 'LibraryController',
        error: e,
      );
    }
  }

  // ========== HISTORIQUE ==========

  /// Supprime un insecte de l'historique
  Future<void> removeFromHistory(String insectId) async {
    try {
      await _insectRepository.removeFromHistory(insectId);
      history.removeWhere((insect) => insect.id == insectId);
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Vide l'historique
  Future<void> clearHistory() async {
    try {
      await _insectRepository.clearHistory();
      history.clear();
    } catch (e) {
      // Error handling without snackbar
    }
  }

  // ========== COLLECTIONS ==========

  /// Crée une nouvelle collection
  Future<void> createCollection(String name, String description) async {
    try {
      await createCollectionSilent(name: name, description: description);
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Crée une nouvelle collection et retourne l'objet créé (version silencieuse)
  Future<CollectionModel> createCollectionSilent({
    required String name,
    String description = '',
  }) async {
    if (name.trim().isEmpty) {
      throw Exception('Le nom de la collection ne peut pas être vide');
    }

    final collection = CollectionModel.create(name.trim(), description.trim());

    await _insectRepository.saveCollection(collection);
    await loadCollections();

    return collection;
  }

  /// Supprime une collection
  Future<void> deleteCollection(String collectionId) async {
    try {
      await _insectRepository.deleteCollection(collectionId);
      collections.removeWhere((collection) => collection.id == collectionId);
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Ajoute un insecte à une collection
  Future<void> addInsectToCollection(
    String collectionId,
    String insectId,
  ) async {
    try {
      await addInsectToCollectionSilent(collectionId, insectId);
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Ajoute un insecte à une collection (version silencieuse)
  Future<void> addInsectToCollectionSilent(
    String collectionId,
    String insectId,
  ) async {
    final insect = history.firstWhere((i) => i.id == insectId);
    await _insectRepository.addInsectToCollection(collectionId, insect);
    await loadCollections();
  }

  /// Retire un insecte d'une collection
  Future<void> removeInsectFromCollection(
    String collectionId,
    String insectId,
  ) async {
    try {
      await _insectRepository.removeInsectFromCollection(
        collectionId,
        insectId,
      );
      await loadCollections();
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Récupère les insectes d'une collection
  List<InsectModel> getInsectsInCollection(String collectionId) {
    try {
      final collection = collections.firstWhere((c) => c.id == collectionId);
      return history
          .where((insect) => collection.insectIds.contains(insect.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Vérifie si un insecte est dans une collection
  bool isInsectInCollection(String collectionId, String insectId) {
    try {
      final collection = collections.firstWhere((c) => c.id == collectionId);
      return collection.insectIds.contains(insectId);
    } catch (e) {
      return false;
    }
  }

  /// Recherche dans les collections
  Future<List<CollectionModel>> searchCollections(String query) async {
    if (query.trim().isEmpty) return collections.toList();

    final lowerQuery = query.toLowerCase();
    return collections.where((collection) {
      return collection.name.toLowerCase().contains(lowerQuery) ||
          collection.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Ajoute plusieurs insectes à une collection
  Future<void> addInsectsToCollection(
    String collectionId,
    List<String> insectIds,
  ) async {
    try {
      for (final insectId in insectIds) {
        final insect = history.firstWhere((i) => i.id == insectId);
        await _insectRepository.addInsectToCollection(collectionId, insect);
      }
      await loadCollections();
    } catch (e) {
      throw Exception('Impossible d\'ajouter les insectes à la collection: $e');
    }
  }

  /// Recherche dans l'historique
  List<InsectModel> searchHistory(String query) {
    if (query.trim().isEmpty) return history;

    final lowerQuery = query.toLowerCase();
    return history.where((insect) {
      return insect.name.toLowerCase().contains(lowerQuery) ||
          insect.scientificName.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
