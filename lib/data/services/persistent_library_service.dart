import '../models/insect_model.dart';
import '../models/collection_model.dart';
import 'database_service.dart';
import 'image_storage_service.dart';
import '../../core/utils/logger.dart';

/// Service unifié pour la gestion persistante de la bibliothèque
/// Responsabilité : Coordination entre la base de données et le stockage d'images
class PersistentLibraryService {
  late final DatabaseService _databaseService;
  late final ImageStorageService _imageStorageService;

  bool _isInitialized = false;

  /// Initialise le service
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      Logger.info('🚀 Initialisation du PersistentLibraryService');

      _databaseService = DatabaseService();
      _imageStorageService = ImageStorageService();

      // Initialiser les services
      await _imageStorageService.init();
      await _databaseService.database; // Force l'initialisation de la DB

      _isInitialized = true;
      Logger.info('✅ PersistentLibraryService initialisé avec succès');
    } catch (e) {
      Logger.error(
        '❌ Erreur lors de l\'initialisation du PersistentLibraryService: $e',
      );
      rethrow;
    }
  }

  /// S'assure que le service est initialisé
  Future<void> _ensureInitialized() async {
    if (!_isInitialized) {
      await init();
    }
  }

  // ========== GESTION DE L'HISTORIQUE ==========

  /// Ajoute un insecte à l'historique avec sauvegarde d'image
  Future<void> addToHistory(InsectModel insect) async {
    await _ensureInitialized();

    try {
      Logger.info('📚 Ajout à l\'historique: ${insect.name}');

      // Sauvegarder l'image de manière persistante
      String? persistentImagePath;
      if (insect.imagePath.isNotEmpty) {
        Logger.info(
          '🖼️ Tentative de sauvegarde de l\'image: ${insect.imagePath}',
        );

        // Vérifier que le fichier source existe
        final sourceExists = await _imageStorageService.imageExists(
          insect.imagePath,
        );
        if (!sourceExists) {
          Logger.warning('⚠️ Fichier source inexistant: ${insect.imagePath}');
          persistentImagePath = ''; // Pas d'image
        } else {
          persistentImagePath = await _imageStorageService.saveImage(
            insect.imagePath,
            insect.id,
          );

          if (persistentImagePath == null) {
            Logger.warning(
              '⚠️ Impossible de sauvegarder l\'image, pas d\'image sauvegardée',
            );
            persistentImagePath = '';
          } else {
            Logger.info(
              '✅ Image sauvegardée avec succès: $persistentImagePath',
            );
          }
        }
      } else {
        Logger.info('ℹ️ Pas d\'image à sauvegarder pour ${insect.name}');
        persistentImagePath = '';
      }

      // Créer une copie avec le chemin persistant
      final persistentInsect = InsectModel(
        id: insect.id,
        name: insect.name,
        scientificName: insect.scientificName,
        description: insect.description,
        imagePath: persistentImagePath,
        identifiedAt: insect.identifiedAt,
        confidence: insect.confidence,
        characteristics: insect.characteristics,
        habitat: insect.habitat,
        diet: insect.diet,
        size: insect.size,
        isDangerous: insect.isDangerous,
        family: insect.family,
        genus: insect.genus,
        sizeInfo: insect.sizeInfo,
        distribution: insect.distribution,
        habitatDetails: insect.habitatDetails,
        activeSeasons: insect.activeSeasons,
        behavior: insect.behavior,
        dietDetails: insect.dietDetails,
        impactOnOrganisms: insect.impactOnOrganisms,
        dangerLevel: insect.dangerLevel,
        dangerDetails: insect.dangerDetails,
        controlPrevention: insect.controlPrevention,
        safetyAdvice: insect.safetyAdvice,
        interestingFacts: insect.interestingFacts,
        conservationStatus: insect.conservationStatus,
        ecologicalImportance: insect.ecologicalImportance,
      );

      // Sauvegarder en base de données
      await _databaseService.insertOrUpdateInsect(persistentInsect);

      Logger.info('✅ Insecte ajouté à l\'historique avec succès');
    } catch (e) {
      Logger.error('❌ Erreur lors de l\'ajout à l\'historique: $e');
      rethrow;
    }
  }

  /// Récupère l'historique des insectes
  Future<List<InsectModel>> getHistory() async {
    await _ensureInitialized();

    try {
      final insects = await _databaseService.getAllInsects();

      // Vérifier que les images existent toujours
      final validInsects = <InsectModel>[];
      for (final insect in insects) {
        if (insect.imagePath.isNotEmpty) {
          final imageExists = await _imageStorageService.imageExists(
            insect.imagePath,
          );
          if (imageExists) {
            validInsects.add(insect);
          } else {
            Logger.warning(
              '⚠️ Image manquante pour ${insect.name}: ${insect.imagePath}',
            );
            // Garder l'insecte mais marquer l'image comme manquante
            validInsects.add(insect);
          }
        } else {
          validInsects.add(insect);
        }
      }

      return validInsects;
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération de l\'historique: $e');
      return [];
    }
  }

  /// Supprime un insecte de l'historique
  Future<void> removeFromHistory(String insectId) async {
    await _ensureInitialized();

    try {
      // Récupérer l'insecte pour obtenir le chemin de l'image
      final insect = await _databaseService.getInsectById(insectId);

      if (insect != null && insect.imagePath.isNotEmpty) {
        // Supprimer l'image
        await _imageStorageService.deleteImage(insect.imagePath);
      }

      // Supprimer de la base de données
      await _databaseService.deleteInsect(insectId);

      Logger.info('🗑️ Insecte supprimé de l\'historique: $insectId');
    } catch (e) {
      Logger.error('❌ Erreur lors de la suppression de l\'historique: $e');
      rethrow;
    }
  }

  /// Vide l'historique
  Future<void> clearHistory() async {
    await _ensureInitialized();

    try {
      // Récupérer tous les chemins d'images
      final imagePaths = await _databaseService.getAllImagePaths();

      // Supprimer toutes les images
      for (final imagePath in imagePaths) {
        await _imageStorageService.deleteImage(imagePath);
      }

      // Vider la base de données
      await _databaseService.clearAllInsects();

      Logger.info('🗑️ Historique vidé complètement');
    } catch (e) {
      Logger.error('❌ Erreur lors du vidage de l\'historique: $e');
      rethrow;
    }
  }

  /// Recherche des insectes
  Future<List<InsectModel>> searchInsects(String query) async {
    await _ensureInitialized();

    try {
      return await _databaseService.searchInsects(query);
    } catch (e) {
      Logger.error('❌ Erreur lors de la recherche: $e');
      return [];
    }
  }

  // ========== GESTION DES COLLECTIONS ==========

  /// Récupère toutes les collections
  Future<List<CollectionModel>> getCollections() async {
    await _ensureInitialized();

    try {
      return await _databaseService.getAllCollections();
    } catch (e) {
      Logger.error('❌ Erreur lors de la récupération des collections: $e');
      return [];
    }
  }

  /// Crée une nouvelle collection
  Future<void> createCollection(String name, String description) async {
    await _ensureInitialized();

    try {
      final collection = CollectionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        description: description,
        createdAt: DateTime.now(),
        insectIds: [],
      );

      await _databaseService.saveCollection(collection);

      Logger.info('📁 Collection créée: $name');
    } catch (e) {
      Logger.error('❌ Erreur lors de la création de la collection: $e');
      rethrow;
    }
  }

  /// Supprime une collection
  Future<void> deleteCollection(String collectionId) async {
    await _ensureInitialized();

    try {
      await _databaseService.deleteCollection(collectionId);

      Logger.info('🗑️ Collection supprimée: $collectionId');
    } catch (e) {
      Logger.error('❌ Erreur lors de la suppression de la collection: $e');
      rethrow;
    }
  }

  /// Ajoute un insecte à une collection
  Future<void> addInsectToCollection(
    String collectionId,
    String insectId,
  ) async {
    await _ensureInitialized();

    try {
      await _databaseService.addInsectToCollection(collectionId, insectId);

      Logger.info(
        '➕ Insecte ajouté à la collection: $insectId -> $collectionId',
      );
    } catch (e) {
      Logger.error('❌ Erreur lors de l\'ajout à la collection: $e');
      rethrow;
    }
  }

  /// Supprime un insecte d'une collection
  Future<void> removeInsectFromCollection(
    String collectionId,
    String insectId,
  ) async {
    await _ensureInitialized();

    try {
      await _databaseService.removeInsectFromCollection(collectionId, insectId);

      Logger.info(
        '➖ Insecte retiré de la collection: $insectId <- $collectionId',
      );
    } catch (e) {
      Logger.error('❌ Erreur lors du retrait de la collection: $e');
      rethrow;
    }
  }

  /// Ferme le service
  Future<void> close() async {
    if (_isInitialized) {
      await _databaseService.close();
      _isInitialized = false;
      Logger.info('🔒 PersistentLibraryService fermé');
    }
  }
}
