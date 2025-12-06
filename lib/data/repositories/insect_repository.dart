import '../models/insect_model.dart';
import '../models/collection_model.dart';
import 'base_repository.dart';

/// Repository interface for insect-related data operations
abstract class InsectRepository extends BaseRepository<InsectModel, String> {
  // History operations
  Future<List<InsectModel>> getHistory();
  Future<void> addToHistory(InsectModel insect);
  Future<void> removeFromHistory(String id);
  Future<void> clearHistory();
  
  // Collection operations
  Future<List<CollectionModel>> getCollections();
  Future<void> saveCollection(CollectionModel collection);
  Future<void> deleteCollection(String id);
  Future<void> addInsectToCollection(String collectionId, InsectModel insect);
  Future<void> removeInsectFromCollection(String collectionId, String insectId);
}
