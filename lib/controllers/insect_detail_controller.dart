import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../data/services/library_service.dart';
import '../core/services/navigation_service.dart';
import '../data/models/identification_result.dart';
import '../data/models/insect_model.dart';
import '../data/models/collection_model.dart';
import '../core/utils/logger.dart';
import '../core/utils/collection_helpers.dart';

/// Controller pour l'écran de détail d'insecte
/// Responsabilité : Gestion de l'état et logique métier du détail d'insecte
class InsectDetailController extends GetxController {
  // Services injectés
  late final LibraryService _libraryService;
  late final NavigationService _navigationService;

  // États observables
  final Rx<IdentificationResult?> result = Rx<IdentificationResult?>(null);
  final RxString imagePath = ''.obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isSaved = false.obs;
  final RxBool isAddingToCollection = false.obs;

  // Collections disponibles
  final RxList<CollectionModel> availableCollections = <CollectionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
    _loadArguments();
    _loadCollections();
    _checkIfSaved();
  }

  /// Initialise les services
  void _initializeServices() {
    try {
      _libraryService = Get.find<LibraryService>();
      _navigationService = Get.find<NavigationService>();
      Logger.info('InsectDetailController services initialized successfully');
    } catch (e) {
      Logger.error('Error initializing InsectDetailController services: $e');
      errorMessage.value = 'Erreur d\'initialisation des services';
    }
  }

  /// Charge les arguments passés à l'écran
  void _loadArguments() {
    try {
      final arguments = Get.arguments as Map<String, dynamic>?;
      if (arguments != null) {
        result.value = arguments['result'] as IdentificationResult?;
        imagePath.value = arguments['imagePath'] as String? ?? '';

        Logger.info('Arguments loaded successfully');
      } else {
        Logger.warning('No arguments provided to InsectDetailScreen');
      }
    } catch (e) {
      Logger.error('Error loading arguments: $e');
      errorMessage.value = 'Erreur lors du chargement des données';
    }
  }

  /// Charge les collections disponibles
  Future<void> _loadCollections() async {
    try {
      final collections = await _libraryService.getCollections();
      availableCollections.value = collections;
      Logger.info('Collections loaded: ${collections.length}');
    } catch (e) {
      Logger.error('Error loading collections: $e');
    }
  }

  /// Vérifie si l'insecte est déjà sauvegardé
  Future<void> _checkIfSaved() async {
    if (result.value == null) return;

    try {
      final history = await _libraryService.getHistory();
      isSaved.value = history.any(
        (insect) => insect.scientificName == result.value!.scientificName,
      );
      Logger.info('Saved status checked: ${isSaved.value}');
    } catch (e) {
      Logger.error('Error checking saved status: $e');
    }
  }

  /// Sauvegarde l'insecte dans l'historique
  Future<void> saveToHistory() async {
    if (result.value == null) return;

    try {
      isLoading.value = true;
      clearError();

      final insectModel = InsectModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: result.value!.name,
        scientificName: result.value!.scientificName,
        description: result.value!.description,
        imagePath: imagePath.value,
        identifiedAt: DateTime.now(),
        confidence: result.value!.confidence,
        characteristics: result.value!.characteristics,
        habitat: result.value!.habitat,
        diet: result.value!.diet,
        size: result.value!.size,
        isDangerous: result.value!.isDangerous,
        family: result.value!.family,
        genus: result.value!.genus,
      );

      await _libraryService.addToHistory(insectModel);
      isSaved.value = true;

      Logger.info('Insect saved to history successfully');

      Get.snackbar(
        'Sauvegardé',
        '${result.value!.name} a été ajouté à votre historique',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      CollectionHelpers.lightHaptic();
    } catch (e) {
      Logger.error('Error saving to history: $e');
      errorMessage.value = 'Erreur lors de la sauvegarde';

      Get.snackbar(
        'Erreur',
        'Impossible de sauvegarder cet insecte',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Ajoute l'insecte à une collection
  Future<void> addToCollection(CollectionModel collection) async {
    if (result.value == null) return;

    try {
      isAddingToCollection.value = true;
      clearError();

      // D'abord sauvegarder dans l'historique si pas déjà fait
      if (!isSaved.value) {
        await saveToHistory();
      }

      // TODO: Implémenter l'ajout à une collection
      Logger.info(
        'Insect ${result.value!.name} would be added to collection: ${collection.name}',
      );

      Get.snackbar(
        'Fonctionnalité',
        'Ajout à une collection - À implémenter',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      CollectionHelpers.lightHaptic();
    } catch (e) {
      Logger.error('Error adding to collection: $e');
      errorMessage.value = 'Erreur lors de l\'ajout à la collection';

      Get.snackbar(
        'Erreur',
        'Impossible d\'ajouter à cette collection',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isAddingToCollection.value = false;
    }
  }

  /// Partage les informations de l'insecte
  Future<void> shareInsect() async {
    if (result.value == null) return;

    try {
      final shareText =
          '''
🐛 ${result.value!.name}
📝 Nom scientifique: ${result.value!.scientificName}
👨‍🔬 Famille: ${result.value!.family}
🎯 Confiance: ${(result.value!.confidence * 100).toInt()}%

${result.value!.description}

Identifié avec Insect ID
''';

      if (imagePath.value.isNotEmpty) {
        await Share.shareXFiles([XFile(imagePath.value)], text: shareText);
      } else {
        await Share.share(shareText);
      }

      Logger.info('Insect shared successfully');
      CollectionHelpers.lightHaptic();
    } catch (e) {
      Logger.error('Error sharing insect: $e');
    }
  }

  /// Affiche le bottom sheet pour ajouter à une collection
  void showAddToCollectionSheet() {
    if (availableCollections.isEmpty) {
      return;
    }

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Get.theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ajouter à une collection', style: Get.textTheme.titleLarge),
            const SizedBox(height: 16),

            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: availableCollections.length,
                itemBuilder: (context, index) {
                  final collection = availableCollections[index];
                  return ListTile(
                    leading: const Icon(Icons.folder),
                    title: Text(collection.name),
                    subtitle: Text('${collection.insectCount} insectes'),
                    onTap: () {
                      Get.back();
                      addToCollection(collection);
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }

  /// Navigue vers l'écran de création de collection
  void navigateToCreateCollection() {
    // TODO: Implémenter la navigation vers la création de collection
  }

  /// Retourne à l'écran précédent
  void goBack() {
    _navigationService.back();
  }

  /// Efface les erreurs
  void clearError() {
    errorMessage.value = '';
  }

  /// Vérifie si les données sont valides
  bool get hasValidData => result.value != null;

  /// Obtient le score de confiance formaté
  String get confidenceText {
    if (result.value == null) return '0%';
    return '${(result.value!.confidence * 100).toInt()}%';
  }

  /// Obtient la couleur du score de confiance
  Color get confidenceColor {
    if (result.value == null) return Colors.grey;

    final confidence = result.value!.confidence;
    if (confidence >= 0.8) {
      return Colors.green;
    } else if (confidence >= 0.6) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  /// Vérifie si l'image est disponible
  bool get hasImage => imagePath.value.isNotEmpty;

  /// Obtient le titre de l'insecte
  String get insectTitle {
    return result.value?.name ?? 'Insecte inconnu';
  }

  /// Obtient le nom scientifique
  String get scientificName {
    return result.value?.scientificName ?? '';
  }

  /// Obtient la famille
  String get family {
    return result.value?.family ?? '';
  }

  /// Obtient la description
  String get description {
    return result.value?.description ?? '';
  }
}
