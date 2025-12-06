import '../models/discover_insect.dart';
import '../models/insect_category.dart';

/// Service for discovering insects using AI and mock data
class DiscoverAIService {
  /// Search insects by query
  Future<List<DiscoverInsect>> searchInsects(String query) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    final allInsects = DiscoverInsect.getMockInsects();

    if (query.isEmpty) {
      return allInsects;
    }

    // Filter insects based on query
    return allInsects.where((insect) {
      final name = insect.name.toLowerCase();
      final scientificName = insect.scientificName.toLowerCase();
      final description = insect.description.toLowerCase();
      final searchLower = query.toLowerCase();

      return name.contains(searchLower) ||
          scientificName.contains(searchLower) ||
          description.contains(searchLower);
    }).toList();
  }

  /// Get insects by category
  Future<List<DiscoverInsect>> getInsectsByCategory(String categoryId) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 300));

    final allInsects = DiscoverInsect.getMockInsects();

    if (categoryId == 'all' || categoryId.isEmpty) {
      return allInsects;
    }

    return allInsects
        .where((insect) => insect.categoryId == categoryId)
        .toList();
  }

  /// Get all categories
  Future<List<InsectCategory>> getCategories() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 200));

    return InsectCategory.getMockCategories();
  }

  /// Refresh data (simulate cache refresh)
  Future<void> refreshData() async {
    // Simulate refresh delay
    await Future.delayed(const Duration(milliseconds: 1000));

    // In a real implementation, this would refresh cached data
    // For now, we just simulate the delay
  }
}
