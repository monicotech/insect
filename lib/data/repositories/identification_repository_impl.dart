import '../models/identification_result.dart';
import '../services/gpt_service.dart';
import '../services/firebase_remote_config_service.dart';
import 'identification_repository.dart';

/// Implementation of IdentificationRepository using GPT and Firebase services
class IdentificationRepositoryImpl implements IdentificationRepository {
  final GPTService _gptService;
  final FirebaseRemoteConfigService _configService;

  IdentificationRepositoryImpl({
    required GPTService gptService,
    required FirebaseRemoteConfigService configService,
  }) : _gptService = gptService,
       _configService = configService;

  @override
  Future<IdentificationResult?> identifyInsectFromImage(
    String imagePath,
  ) async {
    return await _gptService.identifyInsectFromImage(imagePath);
  }

  @override
  Future<IdentificationResult?> identifyInsectFromImageForced(
    String imagePath,
  ) async {
    return await _gptService.identifyInsectFromImageForced(imagePath);
  }

  @override
  Future<Map<String, dynamic>> getConfigInfo() async {
    return _gptService.configInfo;
  }

  @override
  Future<void> refreshConfig() async {
    await _configService.refreshConfig();
  }
}
