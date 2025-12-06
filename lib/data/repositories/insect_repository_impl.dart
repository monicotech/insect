import '../models/insect_model.dart';
import '../models/collection_model.dart';
import '../services/library_service.dart';

import 'insect_repository.dart';

/// Implementation of InsectRepository using local storage services
class InsectRepositoryImpl implements InsectRepository {
  final LibraryService _libraryService;
  InsectRepositoryImpl({required LibraryService libraryService})
    : _libraryService = libraryService;

  @override
  Future<List<InsectModel>> getAll() async {
    return await getHistory();
  }

  @override
  Future<InsectModel?> getById(String id) async {
    final insects = await getHistory();
    try {
      return insects.firstWhere((insect) => insect.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> save(InsectModel entity) async {
    await addToHistory(entity);
  }

  @override
  Future<void> delete(String id) async {
    await removeFromHistory(id);
  }

  @override
  Future<void> clear() async {
    await clearHistory();
  }

  // History operations
  @override
  Future<List<InsectModel>> getHistory() async {
    return await _libraryService.getHistory();
  }

  @override
  Future<void> addToHistory(InsectModel insect) async {
    await _libraryService.addToHistory(insect);
  }

  @override
  Future<void> removeFromHistory(String id) async {
    await _libraryService.removeFromHistory(id);
  }

  @override
  Future<void> clearHistory() async {
    await _libraryService.clearHistory();
  }

  // Collection operations
  @override
  Future<List<CollectionModel>> getCollections() async {
    return await _libraryService.getCollections();
  }

  @override
  Future<void> saveCollection(CollectionModel collection) async {
    await _libraryService.createCollection(
      collection.name,
      collection.description,
    );
  }

  @override
  Future<void> deleteCollection(String id) async {
    await _libraryService.deleteCollection(id);
  }

  @override
  Future<void> addInsectToCollection(
    String collectionId,
    InsectModel insect,
  ) async {
    await _libraryService.addInsectToCollection(collectionId, insect.id);
  }

  @override
  Future<void> removeInsectFromCollection(
    String collectionId,
    String insectId,
  ) async {
    await _libraryService.removeInsectFromCollection(collectionId, insectId);
  }
}
