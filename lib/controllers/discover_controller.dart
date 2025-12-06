import 'dart:async';
import 'package:get/get.dart';
import '../data/models/insect_category.dart';
import '../data/models/discover_insect.dart';
import '../data/models/article_model.dart';
import '../data/models/fact_model.dart';
import '../data/repositories/discover_repository.dart';
import 'settings_controller.dart';

class DiscoverController extends GetxController {
  late DiscoverRepository _discoverRepository;
  // États observables
  final RxBool isLoading = false.obs;
  final RxBool isLoadingCategory = false.obs;
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategoryId = ''.obs;
  final RxList<DiscoverInsect> insects = <DiscoverInsect>[].obs;
  final RxList<DiscoverInsect> filteredInsects = <DiscoverInsect>[].obs;
  final RxList<InsectCategory> categories = <InsectCategory>[].obs;
  final RxString selectedCategory = 'all'.obs;

  // New observables for articles and facts
  final RxList<ArticleModel> articles = <ArticleModel>[].obs;
  final RxList<ArticleModel> filteredArticles = <ArticleModel>[].obs;
  final RxList<FactModel> facts = <FactModel>[].obs;
  final RxList<String> bookmarkedArticles = <String>[].obs;
  final RxList<String> bookmarkedFacts = <String>[].obs;
  final RxString articleQuery = ''.obs;
  final RxString articleCategory = 'Tous'.obs;
  final RxInt currentFactIndex = 0.obs;
  final RxList<int> recentFactIndices = <int>[].obs;

  // Debounce timer for search
  Timer? _searchDebounceTimer;

  @override
  void onInit() {
    super.onInit();
    _discoverRepository = Get.find<DiscoverRepository>();
    loadData();
    loadArticlesAndFacts();

    // Listen to language changes to reload articles and facts
    // Use a delayed approach to ensure SettingsController is initialized
    Future.delayed(const Duration(milliseconds: 100), () {
      try {
        final settingsController = Get.find<SettingsController>();
        ever(settingsController.currentLanguage, (_) {
          // Clear cache to force reload with new language
          _discoverRepository.clearCache();
          loadArticlesAndFacts();
        });
      } catch (e) {
        // Error handling without debug print
      }
    });
  }

  @override
  void onClose() {
    _searchDebounceTimer?.cancel();
    super.onClose();
  }

  /// Charge les données d'insectes
  Future<void> loadData() async {
    try {
      isLoading.value = true;

      // Charger les données depuis le repository
      final sampleCategories = await _discoverRepository.getCategories();
      categories.assignAll(sampleCategories);

      // Charger tous les insectes initialement
      await refreshData();
    } catch (e) {
      // Error handling without debug print
    } finally {
      isLoading.value = false;
    }
  }

  /// Rafraîchit les données
  Future<void> refreshData() async {
    try {
      await _discoverRepository.refreshData();

      // Recharger les insectes selon le filtre actuel
      if (selectedCategory.value == 'all' || selectedCategory.value.isEmpty) {
        final allInsects = await _discoverRepository.searchInsects('');
        insects.assignAll(allInsects);
        filteredInsects.assignAll(allInsects);
      } else {
        await filterByCategory(selectedCategory.value);
      }
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Recherche des insectes
  Future<void> searchInsects(String query) async {
    try {
      searchQuery.value = query;
      isSearching.value = query.isNotEmpty;

      final results = await _discoverRepository.searchInsects(query);
      filteredInsects.assignAll(results);
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Efface la recherche
  void clearSearch() {
    searchQuery.value = '';
    isSearching.value = false;
    filteredInsects.assignAll(insects);
  }

  /// Filtre par catégorie
  Future<void> filterByCategory(String categoryId) async {
    try {
      selectedCategory.value = categoryId;

      if (categoryId == 'all' || categoryId.isEmpty) {
        final allInsects = await _discoverRepository.searchInsects('');
        filteredInsects.assignAll(allInsects);
      } else {
        final filtered = await _discoverRepository.getInsectsByCategory(
          categoryId,
        );
        filteredInsects.assignAll(filtered);
      }
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Vérifie si une catégorie est sélectionnée
  bool isCategorySelected(String categoryId) {
    return selectedCategoryId.value == categoryId;
  }

  /// Efface tous les filtres
  void clearFilters() {
    searchQuery.value = '';
    selectedCategoryId.value = '';
    isSearching.value = false;
    filteredInsects.assignAll(insects);
  }

  /// Obtient le texte des résultats de recherche
  String get searchResultsText {
    if (searchQuery.value.isNotEmpty) {
      return '${filteredInsects.length} ${'search_results'.tr} "${searchQuery.value}"';
    } else if (selectedCategoryId.value.isNotEmpty) {
      return '${filteredInsects.length} ${'insects_in_category'.tr}';
    } else {
      return '${filteredInsects.length} ${'insects_discovered'.tr}';
    }
  }

  /// Sélectionne une catégorie par ID
  void selectCategoryById(String categoryId) {
    selectedCategoryId.value = categoryId;
    isLoadingCategory.value = true;

    // Simuler un chargement
    Future.delayed(const Duration(milliseconds: 500), () {
      filterByCategory(categoryId);
      isLoadingCategory.value = false;
    });
  }

  /// Obtient les statistiques
  Map<String, int> get statistics {
    return {
      'total': insects.length,
      'butterflies': insects.where((i) => i.categoryId == 'butterflies').length,
      'beetles': insects.where((i) => i.categoryId == 'beetles').length,
      'bees': insects.where((i) => i.categoryId == 'bees').length,
      'ants': insects.where((i) => i.categoryId == 'ants').length,
      'spiders': insects.where((i) => i.categoryId == 'spiders').length,
      'dragonflies': insects.where((i) => i.categoryId == 'dragonflies').length,
    };
  }

  // ==================== NEW METHODS FOR ARTICLES AND FACTS ====================

  /// Charge les articles et facts
  Future<void> loadArticlesAndFacts() async {
    try {
      isLoading.value = true;

      // Charger les articles
      final loadedArticles = await _discoverRepository.fetchArticles();
      articles.assignAll(loadedArticles);
      filteredArticles.assignAll(loadedArticles);

      // Charger les facts
      final loadedFacts = await _discoverRepository.fetchFacts();
      facts.assignAll(loadedFacts);
    } catch (e) {
      // Error handling without debug print
    } finally {
      isLoading.value = false;
    }
  }

  /// Recherche d'articles avec debounce
  void searchArticles(String query) {
    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(const Duration(milliseconds: 300), () {
      _performArticleSearch(query);
    });
  }

  /// Effectue la recherche d'articles
  Future<void> _performArticleSearch(String query) async {
    try {
      articleQuery.value = query;

      final results = await _discoverRepository.fetchArticles(
        query: query.isEmpty ? null : query,
        category: articleCategory.value == 'Tous'
            ? null
            : articleCategory.value,
      );

      filteredArticles.assignAll(results);
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Filtre les articles par catégorie
  Future<void> filterArticlesByCategory(String category) async {
    try {
      articleCategory.value = category;

      final results = await _discoverRepository.fetchArticles(
        query: articleQuery.value.isEmpty ? null : articleQuery.value,
        category: category == 'Tous' ? null : category,
      );

      filteredArticles.assignAll(results);
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Toggle bookmark pour un article
  void toggleBookmarkArticle(String articleId) {
    final wasBookmarked = bookmarkedArticles.contains(articleId);

    if (wasBookmarked) {
      bookmarkedArticles.remove(articleId);
    } else {
      bookmarkedArticles.add(articleId);
    }

    // Bookmark handling without snackbar
  }

  /// Toggle bookmark pour un fact
  void toggleBookmarkFact(String factId) {
    final wasBookmarked = bookmarkedFacts.contains(factId);

    if (wasBookmarked) {
      bookmarkedFacts.remove(factId);
    } else {
      bookmarkedFacts.add(factId);
    }

    // Mettre à jour le fact dans la liste
    final factIndex = facts.indexWhere((fact) => fact.id == factId);
    if (factIndex != -1) {
      final updatedFact = facts[factIndex].copyWith(bookmarked: !wasBookmarked);
      facts[factIndex] = updatedFact;
    }

    // Bookmark handling without snackbar
  }

  /// Roule un nouveau fact en évitant les répétitions
  void rollFact() {
    if (facts.isEmpty) return;

    int newIndex;
    int attempts = 0;
    const maxAttempts = 10;

    do {
      newIndex = (currentFactIndex.value + 1) % facts.length;
      attempts++;
    } while (recentFactIndices.contains(newIndex) &&
        attempts < maxAttempts &&
        recentFactIndices.length < facts.length);

    currentFactIndex.value = newIndex;

    // Maintenir une liste des 3 derniers facts pour éviter les répétitions
    recentFactIndices.add(newIndex);
    if (recentFactIndices.length > 3) {
      recentFactIndices.removeAt(0);
    }
  }

  /// Obtient le fact actuel
  FactModel? get currentFact {
    if (facts.isEmpty) return null;
    return facts[currentFactIndex.value];
  }

  /// Vérifie si un article est en favoris
  bool isArticleBookmarked(String articleId) {
    return bookmarkedArticles.contains(articleId);
  }

  /// Vérifie si un fact est en favoris
  bool isFactBookmarked(String factId) {
    return bookmarkedFacts.contains(factId);
  }

  /// Obtient les catégories d'articles disponibles
  List<String> get articleCategories {
    final categories = articles
        .map((article) => article.category.tr)
        .toSet()
        .toList();
    categories.sort();
    return ['all_categories'.tr, ...categories];
  }

  /// Efface la recherche d'articles
  void clearArticleSearch() {
    articleQuery.value = '';
    articleCategory.value = 'all_categories'.tr;
    filteredArticles.assignAll(articles);
  }
}
