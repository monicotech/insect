import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/settings_controller.dart';
import '../../data/models/article_model.dart';
import '../../data/models/fact_model.dart';

/// Service de localisation pour les données discover
class LocalizationService extends GetxService {
  static LocalizationService get to => Get.find();

  // Cache des données par langue
  final Map<String, List<ArticleModel>> _articlesCache = {};
  final Map<String, List<FactModel>> _factsCache = {};

  /// Obtient la langue actuelle
  String get currentLanguage {
  try {
    if (Get.isRegistered<SettingsController>()) {
      final lang = Get.find<SettingsController>().currentLanguage.value;
      if (lang.isNotEmpty) return lang; // ✅ éviter valeur vide
    }
  } catch (e) {
    // ignore
  }
  return Get.locale?.languageCode ?? 'en'; // ✅ anglais par défaut
}


  /// Charge les articles dans la langue actuelle
  Future<List<ArticleModel>> loadArticles() async {
    final language = currentLanguage;

    // Vérifier le cache
    if (_articlesCache.containsKey(language)) {
      return _articlesCache[language]!;
    }

    try {
      final fileSuffix = _getFileSuffix(language);

      final String jsonString = await rootBundle.loadString(
        'assets/data/discover_articles_$fileSuffix.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);

      final articles = jsonList
          .map((json) => ArticleModel.fromJson(json))
          .toList();

      // Mettre en cache
      _articlesCache[language] = articles;

      return articles;
    } catch (e) {
      throw Exception('Failed to load articles for language $language: $e');
    }
  }

  /// Charge les facts dans la langue actuelle
  Future<List<FactModel>> loadFacts() async {
    final language = currentLanguage;

    // Vérifier le cache
    if (_factsCache.containsKey(language)) {
      return _factsCache[language]!;
    }

    try {
      final fileSuffix = _getFileSuffix(language);

      final String jsonString = await rootBundle.loadString(
        'assets/data/discover_facts_$fileSuffix.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);

      final facts = jsonList.map((json) => FactModel.fromJson(json)).toList();

      // Mettre en cache
      _factsCache[language] = facts;

      return facts;
    } catch (e) {
      throw Exception('Failed to load facts for language $language: $e');
    }
  }

  /// Vide le cache (à appeler lors du changement de langue)
  void clearCache() {
    _articlesCache.clear();
    _factsCache.clear();
  }

  /// Vide le cache pour une langue spécifique
  void clearCacheForLanguage(String language) {
    _articlesCache.remove(language);
    _factsCache.remove(language);
  }

  /// Obtient le suffixe de fichier basé sur la langue
  String _getFileSuffix(String language) {
  switch (language) {
    case 'fr':
      return 'fr';
    case 'es':
      return 'es';
    case 'en':
    default:
      return 'en'; // ✅ anglais par défaut
  }
}

  /// Précharge toutes les langues (optionnel)
  Future<void> preloadAllLanguages() async {
  final languages = ['en', 'fr', 'es']; // ✅ anglais en premier

  for (final lang in languages) {
    try {
      final fileSuffix = _getFileSuffix(lang);

      // Charger les fichiers manuellement pour chaque langue
      final String articlesJson = await rootBundle.loadString(
        'assets/data/discover_articles_$fileSuffix.json',
      );
      final String factsJson = await rootBundle.loadString(
        'assets/data/discover_facts_$fileSuffix.json',
      );

      final List<dynamic> articlesList = json.decode(articlesJson);
      final List<dynamic> factsList = json.decode(factsJson);

      _articlesCache[lang] =
          articlesList.map((json) => ArticleModel.fromJson(json)).toList();
      _factsCache[lang] =
          factsList.map((json) => FactModel.fromJson(json)).toList();
    } catch (e) {
      if (kDebugMode) debugPrint('⚠️ Erreur preload $lang: $e');
    }
  }
}

}
 