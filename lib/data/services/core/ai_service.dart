import 'package:get/get.dart';
import '../gpt_service.dart';
import '../discover_ai_service.dart';
import '../static_insect_service.dart';
import '../../models/identification_result.dart';
import '../../models/discover_insect.dart';
import '../../../core/utils/logger.dart';

/// Service centralisé pour l'intelligence artificielle
/// Responsabilité : Coordination de tous les services IA (identification, découverte, etc.)
class AIService extends GetxController {
  late final GPTService _gptService;
  late final DiscoverAIService _discoverService;
  late final StaticInsectService _staticService;

  // États observables
  final RxBool isInitialized = false.obs;
  final RxBool isProcessing = false.obs;
  final RxString errorMessage = ''.obs;
  final RxDouble processingProgress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
  }

  /// Initialise tous les services IA
  Future<void> _initializeServices() async {
    try {
      _gptService = Get.find<GPTService>();
      _discoverService = DiscoverAIService();
      _staticService = Get.find<StaticInsectService>();

      isInitialized.value = true;
      Logger.info('AIService initialized successfully');
    } catch (e) {
      Logger.error('Error initializing AIService: $e');
      errorMessage.value = 'Erreur d\'initialisation des services IA';
    }
  }

  // ========== IDENTIFICATION D'INSECTES ==========

  /// Identifie un insecte à partir d'une image
  Future<IdentificationResult?> identifyInsect(String imagePath) async {
    try {
      isProcessing.value = true;
      processingProgress.value = 0.0;

      // Étape 1: Préparation (20%)
      processingProgress.value = 0.2;
      await Future.delayed(const Duration(milliseconds: 500));

      // Étape 2: Analyse IA (60%)
      processingProgress.value = 0.6;
      final result = await _gptService.identifyInsectFromImage(imagePath);

      // Étape 3: Finalisation (100%)
      processingProgress.value = 1.0;
      await Future.delayed(const Duration(milliseconds: 300));

      if (result != null) {
        Logger.info('Insect identified successfully: ${result.name}');
      } else {
        Logger.warning('No insect identified in image');
      }

      return result;
    } catch (e) {
      Logger.error('Error identifying insect: $e');
      errorMessage.value = 'Erreur lors de l\'identification';
      return null;
    } finally {
      isProcessing.value = false;
      processingProgress.value = 0.0;
    }
  }

  /// Identifie un insecte avec mode forcé
  Future<IdentificationResult?> identifyInsectForced(String imagePath) async {
    try {
      isProcessing.value = true;
      processingProgress.value = 0.0;

      // Étape 1: Préparation (20%)
      processingProgress.value = 0.2;
      await Future.delayed(const Duration(milliseconds: 500));

      // Étape 2: Analyse IA forcée (80%)
      processingProgress.value = 0.8;
      final result = await _gptService.identifyInsectFromImageForced(imagePath);

      // Étape 3: Finalisation (100%)
      processingProgress.value = 1.0;
      await Future.delayed(const Duration(milliseconds: 300));

      if (result != null) {
        Logger.info('Insect identified (forced mode): ${result.name}');
      } else {
        Logger.warning('No insect identified even in forced mode');
      }

      return result;
    } catch (e) {
      Logger.error('Error identifying insect (forced): $e');
      errorMessage.value = 'Erreur lors de l\'identification forcée';
      return null;
    } finally {
      isProcessing.value = false;
      processingProgress.value = 0.0;
    }
  }

  // ========== DÉCOUVERTE D'INSECTES ==========

  /// Recherche des insectes pour la découverte
  Future<List<DiscoverInsect>> searchInsects(String query) async {
    try {
      return await _discoverService.searchInsects(query);
    } catch (e) {
      Logger.error('Error searching insects: $e');
      errorMessage.value = 'Erreur lors de la recherche';
      return [];
    }
  }

  /// Obtient des insectes aléatoires pour la découverte
  List<Map<String, dynamic>> getRandomInsects(int count) {
    try {
      return _staticService.getRandomInsects(count);
    } catch (e) {
      Logger.error('Error getting random insects: $e');
      errorMessage.value =
          'Erreur lors de la récupération d\'insectes aléatoires';
      return [];
    }
  }

  /// Obtient un insecte par son ID
  Map<String, dynamic>? getInsectById(String id) {
    try {
      return _staticService.getInsectById(id);
    } catch (e) {
      Logger.error('Error getting insect by ID: $e');
      errorMessage.value = 'Erreur lors de la récupération de l\'insecte';
      return null;
    }
  }

  /// Obtient les statistiques des insectes
  Map<String, int> getInsectStatistics() {
    try {
      return _staticService.statistics;
    } catch (e) {
      Logger.error('Error getting insect statistics: $e');
      errorMessage.value = 'Erreur lors de la récupération des statistiques';
      return {};
    }
  }

  /// Efface les erreurs
  void clearError() {
    errorMessage.value = '';
  }

  /// Annule le traitement en cours
  void cancelProcessing() {
    isProcessing.value = false;
    processingProgress.value = 0.0;
    Logger.info('AI processing cancelled');
  }
}
