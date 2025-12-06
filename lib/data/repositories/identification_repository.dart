import '../models/identification_result.dart';

/// Repository interface for insect identification operations
abstract class IdentificationRepository {
  Future<IdentificationResult?> identifyInsectFromImage(String imagePath);
  Future<IdentificationResult?> identifyInsectFromImageForced(String imagePath);
  Future<Map<String, dynamic>> getConfigInfo();
  Future<void> refreshConfig();
}
