import '../models/discover_insect.dart';
import '../models/insect_category.dart';
import '../models/article_model.dart';
import '../models/fact_model.dart';

/// Repository interface for discover functionality
abstract class DiscoverRepository {
  Future<List<DiscoverInsect>> searchInsects(String query);
  Future<List<DiscoverInsect>> getInsectsByCategory(String categoryId);
  Future<List<InsectCategory>> getCategories();
  Future<void> refreshData();

  // New methods for articles and facts
  Future<List<ArticleModel>> fetchArticles({String? query, String? category});
  Future<List<FactModel>> fetchFacts();

  // Method to clear cache when language changes
  void clearCache();
}
