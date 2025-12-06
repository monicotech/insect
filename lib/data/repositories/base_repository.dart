/// Base repository interface for common CRUD operations
abstract class BaseRepository<T, ID> {
  Future<List<T>> getAll();
  Future<T?> getById(ID id);
  Future<void> save(T entity);
  Future<void> delete(ID id);
  Future<void> clear();
}
