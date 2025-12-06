import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/discover_insect.dart';
import '../models/insect_category.dart';
import '../models/article_model.dart';
import '../models/fact_model.dart';
import '../services/discover_ai_service.dart';
import '../../controllers/settings_controller.dart';
import '../../core/services/localization_service.dart';
import 'discover_repository.dart';

/// Implementation of DiscoverRepository using AI service
class DiscoverRepositoryImpl implements DiscoverRepository {
  final DiscoverAIService _discoverService;

  // Cache pour forcer le rechargement lors du changement de langue
  String? _lastLanguage;
  List<ArticleModel>? _cachedArticles;
  List<FactModel>? _cachedFacts;

  DiscoverRepositoryImpl({required DiscoverAIService discoverService})
    : _discoverService = discoverService;

  @override
  Future<List<DiscoverInsect>> searchInsects(String query) async {
    return await _discoverService.searchInsects(query);
  }

  @override
  Future<List<DiscoverInsect>> getInsectsByCategory(String categoryId) async {
    return await _discoverService.getInsectsByCategory(categoryId);
  }

  @override
  Future<List<InsectCategory>> getCategories() async {
    return await _discoverService.getCategories();
  }

  @override
  Future<void> refreshData() async {
    await _discoverService.refreshData();
  }

  @override
  Future<List<ArticleModel>> fetchArticles({
    String? query,
    String? category,
  }) async {
    try {
      // Use LocalizationService if available, otherwise fallback to direct loading
      List<ArticleModel> articles;

      if (Get.isRegistered<LocalizationService>()) {
        final localizationService = Get.find<LocalizationService>();
        articles = await localizationService.loadArticles();
      } else {
        // Fallback to direct loading
        articles = await _loadArticlesDirect();
      }

      // Apply filters
      if (category != null &&
          category.isNotEmpty &&
          category != 'Tous' &&
          category != 'All' &&
          category != 'Todos') {
        articles = articles
            .where((article) => article.category == category)
            .toList();
      }

      if (query != null && query.isNotEmpty) {
        final lowerQuery = query.toLowerCase();
        articles = articles
            .where(
              (article) =>
                  article.title.toLowerCase().contains(lowerQuery) ||
                  article.subtitle.toLowerCase().contains(lowerQuery) ||
                  article.tags.any(
                    (tag) => tag.toLowerCase().contains(lowerQuery),
                  ),
            )
            .toList();
      }

      return articles;
    } catch (e) {
      throw Exception('Failed to load articles: $e');
    }
  }

  @override
  Future<List<FactModel>> fetchFacts() async {
    try {
      // Use LocalizationService if available, otherwise fallback to direct loading
      if (Get.isRegistered<LocalizationService>()) {
        final localizationService = Get.find<LocalizationService>();
        return await localizationService.loadFacts();
      } else {
        // Fallback to direct loading
        return await _loadFactsDirect();
      }
    } catch (e) {
      throw Exception('Failed to load facts: $e');
    }
  }

  /// Fallback method to load articles directly
  Future<List<ArticleModel>> _loadArticlesDirect() async {
    final currentLanguage = _getCurrentLanguage();
    final fileSuffix = _getFileSuffix(currentLanguage);

    final String jsonString = await rootBundle.loadString(
      'assets/data/discover_articles_$fileSuffix.json',
    );
    final List<dynamic> jsonList = json.decode(jsonString);

    return jsonList.map((json) => ArticleModel.fromJson(json)).toList();
  }

  /// Fallback method to load facts directly
  Future<List<FactModel>> _loadFactsDirect() async {
    final currentLanguage = _getCurrentLanguage();
    final fileSuffix = _getFileSuffix(currentLanguage);

    final String jsonString = await rootBundle.loadString(
      'assets/data/discover_facts_$fileSuffix.json',
    );
    final List<dynamic> jsonList = json.decode(jsonString);

    return jsonList.map((json) => FactModel.fromJson(json)).toList();
  }

  /// Get current language from SettingsController with fallback
  String _getCurrentLanguage() {
    try {
      // Try to get from SettingsController first
      if (Get.isRegistered<SettingsController>()) {
        final settingsController = Get.find<SettingsController>();
        return settingsController.currentLanguage.value;
      }
    } catch (e) {
      // Silent fallback
    }

    // Fallback to Get.locale
    final locale = Get.locale?.languageCode;
    if (locale != null) {
      return locale;
    }

    // Final fallback
    return 'fr';
  }

  /// Force reload of cached data (useful when language changes)
  @override
  void clearCache() {
    if (Get.isRegistered<LocalizationService>()) {
      final localizationService = Get.find<LocalizationService>();
      localizationService.clearCache();
    }
    // Clear local cache as well
    _cachedArticles = null;
    _cachedFacts = null;
    _lastLanguage = null;
  }

  /// Helper method to get file suffix based on locale
  String _getFileSuffix(String locale) {
    switch (locale) {
      case 'en':
        return 'en';
      case 'es':
        return 'es';
      case 'fr':
      default:
        return 'fr';
    }
  }
}
