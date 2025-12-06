import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class StaticInsectService extends GetxController {
  List<Map<String, dynamic>> _insects = [];
  final isLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStaticInsects();
  }

  /// Charge les données statiques d'insectes depuis le fichier JSON
  Future<void> loadStaticInsects() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/static_insect_data.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      _insects = List<Map<String, dynamic>>.from(jsonData['insects']);
      isLoaded.value = true;
    } catch (e) {
      isLoaded.value = false;
    }
  }

  /// Récupère tous les insectes
  List<Map<String, dynamic>> get allInsects => _insects;

  /// Récupère un insecte par son ID
  Map<String, dynamic>? getInsectById(String id) {
    try {
      return _insects.firstWhere((insect) => insect['id'] == id);
    } catch (e) {
      return null;
    }
  }

  /// Récupère des insectes aléatoirement pour les cartes découverte
  List<Map<String, dynamic>> getRandomInsects(int count) {
    if (_insects.isEmpty) return [];

    final shuffled = List<Map<String, dynamic>>.from(_insects)..shuffle();
    return shuffled.take(count).toList();
  }

  /// Récupère les insectes par catégorie (bénéfiques, nuisibles, dangereux)
  List<Map<String, dynamic>> getInsectsByCategory(String category) {
    switch (category.toLowerCase()) {
      case 'beneficial':
        return _insects
            .where(
              (insect) =>
                  insect['quickFacts']?['status']
                      ?.toString()
                      .toLowerCase()
                      .contains('bénéfique') ==
                  true,
            )
            .toList();
      case 'harmful':
        return _insects
            .where(
              (insect) =>
                  insect['quickFacts']?['status']
                      ?.toString()
                      .toLowerCase()
                      .contains('nuisible') ==
                  true,
            )
            .toList();
      case 'dangerous':
        return _insects
            .where(
              (insect) =>
                  insect['quickFacts']?['status']
                      ?.toString()
                      .toLowerCase()
                      .contains('dangereux') ==
                  true,
            )
            .toList();
      default:
        return _insects;
    }
  }

  /// Statistiques sur la collection
  Map<String, int> get statistics {
    final stats = <String, int>{
      'total': _insects.length,
      'beneficial': 0,
      'harmful': 0,
      'dangerous': 0,
      'withArticles': 0,
    };

    for (final insect in _insects) {
      final status =
          insect['quickFacts']?['status']?.toString().toLowerCase() ?? '';

      if (status.contains('bénéfique'))
        stats['beneficial'] = stats['beneficial']! + 1;
      if (status.contains('nuisible')) stats['harmful'] = stats['harmful']! + 1;
      if (status.contains('dangereux'))
        stats['dangerous'] = stats['dangerous']! + 1;
      if (insect['article'] != null)
        stats['withArticles'] = stats['withArticles']! + 1;
    }

    return stats;
  }
}
