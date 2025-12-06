import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../data/services/library_service.dart';
import '../core/services/navigation_service.dart';
import '../data/models/insect_model.dart';
import '../core/utils/logger.dart';
import '../core/utils/collection_helpers.dart';

/// Controller pour l'onglet Historique
/// Responsabilité : Gestion de l'état et logique métier de l'historique
class HistoryController extends GetxController {
  // Services injectés
  late final LibraryService _libraryService;
  late final NavigationService _navigationService;

  // États observables
  final RxList<InsectModel> allHistory = <InsectModel>[].obs;
  final RxList<InsectModel> filteredHistory = <InsectModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;

  // États de sélection
  final RxBool isSelecting = false.obs;
  final RxSet<String> selectedInsectIds = <String>{}.obs;

  // Controller de recherche
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
    _setupSearchListener();
    loadHistory();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  /// Initialise les services
  void _initializeServices() {
    try {
      _libraryService = Get.find<LibraryService>();
      _navigationService = Get.find<NavigationService>();
      Logger.info('HistoryController services initialized successfully');
    } catch (e) {
      Logger.error('Error initializing HistoryController services: $e');
      errorMessage.value = 'initialization_error'.tr;
    }
  }

  /// Configure l'écoute de la recherche
  void _setupSearchListener() {
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      _filterHistory();
    });
  }

  /// Charge l'historique
  Future<void> loadHistory() async {
    try {
      isLoading.value = true;
      clearError();

      Logger.info('Loading history...');
      final history = await _libraryService.getHistory();

      allHistory.value = history;
      _filterHistory();

      Logger.info('History loaded successfully: ${history.length} items');
    } catch (e) {
      Logger.error('Error loading history: $e');
      errorMessage.value = 'history_loading_error'.tr;
    } finally {
      isLoading.value = false;
    }
  }

  /// Rafraîchit l'historique
  Future<void> refreshHistory() async {
    await loadHistory();
  }

  /// Filtre l'historique selon la recherche
  void _filterHistory() {
    if (searchQuery.value.isEmpty) {
      filteredHistory.value = allHistory.toList();
    } else {
      final query = searchQuery.value.toLowerCase();
      filteredHistory.value = allHistory.where((insect) {
        return insect.name.toLowerCase().contains(query) ||
            insect.scientificName.toLowerCase().contains(query) ||
            (insect.family?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  /// Met à jour la requête de recherche
  void updateSearchQuery(String query) {
    searchController.text = query;
  }

  /// Efface la recherche
  void clearSearch() {
    searchController.clear();
  }

  /// Gère le tap sur un élément
  void onItemTap(InsectModel insect) {
    if (isSelecting.value) {
      toggleSelection(insect.id);
    } else {
      navigateToInsectDetail(insect);
    }
  }

  /// Gère le long press sur un élément
  void onItemLongPress(InsectModel insect) {
    if (!isSelecting.value) {
      enterSelectionMode();
      toggleSelection(insect.id);
    }
  }

  /// Entre en mode sélection
  void enterSelectionMode() {
    isSelecting.value = true;
    selectedInsectIds.clear();
    CollectionHelpers.selectionHaptic();
    Logger.info('Entered selection mode');
  }

  /// Sort du mode sélection
  void exitSelectionMode() {
    isSelecting.value = false;
    selectedInsectIds.clear();
    Logger.info('Exited selection mode');
  }

  /// Bascule la sélection d'un élément
  void toggleSelection(String insectId) {
    if (selectedInsectIds.contains(insectId)) {
      selectedInsectIds.remove(insectId);
    } else {
      selectedInsectIds.add(insectId);
    }
    CollectionHelpers.selectionHaptic();
  }

  /// Sélectionne tous les éléments
  void selectAll() {
    final currentHistory = searchQuery.value.isEmpty
        ? allHistory
        : filteredHistory;
    selectedInsectIds.clear();
    selectedInsectIds.addAll(currentHistory.map((insect) => insect.id));
    CollectionHelpers.selectionHaptic();
    Logger.info('Selected all items: ${selectedInsectIds.length}');
  }

  /// Supprime un insecte de l'historique
  Future<void> deleteInsect(InsectModel insect) async {
    try {
      Logger.info('Deleting insect from history: ${insect.id}');

      await _libraryService.removeFromHistory(insect.id);

      // Mettre à jour les listes locales
      allHistory.removeWhere((item) => item.id == insect.id);
      filteredHistory.removeWhere((item) => item.id == insect.id);
      selectedInsectIds.remove(insect.id);

      Logger.info('Insect deleted successfully');
    } catch (e) {
      Logger.error('Error deleting insect: $e');
      errorMessage.value = 'delete_insect_error'.tr;
    }
  }

  /// Supprime les éléments sélectionnés
  Future<void> deleteSelectedItems() async {
    if (selectedInsectIds.isEmpty) return;

    try {
      Logger.info('Deleting selected items: ${selectedInsectIds.length}');

      final selectedIds = selectedInsectIds.toList();

      for (final id in selectedIds) {
        await _libraryService.removeFromHistory(id);
      }

      // Mettre à jour les listes locales
      allHistory.removeWhere((item) => selectedIds.contains(item.id));
      filteredHistory.removeWhere((item) => selectedIds.contains(item.id));

      exitSelectionMode();

      Logger.info('Selected items deleted successfully');
    } catch (e) {
      Logger.error('Error deleting selected items: $e');
      errorMessage.value = 'delete_insect_error'.tr;
    }
  }

  /// Ajoute les éléments sélectionnés à une collection
  void addSelectedToCollection() {
    if (selectedInsectIds.isEmpty) return;

    final selectedInsects = allHistory
        .where((insect) => selectedInsectIds.contains(insect.id))
        .toList();

    // Afficher le bottom sheet de sélection de collection
    // Cette logique sera déléguée à un service de collection
    Logger.info('Adding ${selectedInsects.length} items to collection');

    // TODO: Implémenter la logique d'ajout à une collection
  }

  /// Navigue vers le détail d'un insecte
  void navigateToInsectDetail(InsectModel insect) {
    _navigationService.toNamed('/insect-detail', arguments: {'insect': insect});
  }

  /// Efface les erreurs
  void clearError() {
    errorMessage.value = '';
  }

  /// Vérifie si l'historique est vide
  bool get isEmpty => allHistory.isEmpty;

  /// Vérifie si la recherche est active
  bool get hasSearchQuery => searchQuery.value.isNotEmpty;

  /// Obtient le nombre d'éléments sélectionnés
  int get selectedCount => selectedInsectIds.length;

  /// Vérifie si tous les éléments sont sélectionnés
  bool get isAllSelected {
    final currentHistory = hasSearchQuery ? filteredHistory : allHistory;
    return currentHistory.isNotEmpty &&
        selectedInsectIds.length == currentHistory.length;
  }
}
