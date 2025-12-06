import 'package:get/get.dart';
import '../data/services/firebase_remote_config_service.dart';
import '../data/services/gpt_service.dart';

/// Contrôleur pour l'écran de debug de configuration
class ConfigDebugController extends GetxController {
  late FirebaseRemoteConfigService _configService;
  late GPTService _gptService;

  // États observables
  final isLoading = false.obs;
  final configStatus = <String, dynamic>{}.obs;
  final apiTestResult = Rxn<bool>();
  final lastRefreshTime = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    _configService = Get.find<FirebaseRemoteConfigService>();
    _gptService = Get.find<GPTService>();
    _loadConfigStatus();
  }

  /// Charge le statut actuel de la configuration
  void _loadConfigStatus() {
    configStatus.value = {
      ..._configService.configurationStatus,
      'all_configs': _configService.allConfigs,
    };
  }

  /// Rafraîchit la configuration Remote Config
  Future<void> refreshConfig() async {
    try {
      isLoading.value = true;

      await _configService.refreshConfig();
      lastRefreshTime.value = DateTime.now();
      _loadConfigStatus();
    } catch (e) {
      // Error handling without snackbar
    } finally {
      isLoading.value = false;
    }
  }

  /// Teste la connexion à l'API OpenAI
  Future<void> testApiConnection() async {
    try {
      isLoading.value = true;
      apiTestResult.value = null;

      final result = await _gptService.testApiConnection();
      apiTestResult.value = result;
    } catch (e) {
      apiTestResult.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Affiche le guide de configuration
  void showConfigurationGuide() {
    _configService.printConfigurationGuide();
    Get.snackbar(
      'Guide de configuration',
      'Consultez les logs pour voir le guide détaillé',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 3),
    );
  }

  /// Récupère les informations de diagnostic
  Map<String, dynamic> get diagnosticInfo {
    return {
      'timestamp': DateTime.now().toIso8601String(),
      'config_loaded': _configService.isConfigLoaded.value,
      'api_key_configured': _configService.isApiKeyConfigured,
      'api_key_valid_format': _configService.hasLikelyValidKey,
      'configuration_valid': _configService.isConfigurationValid,
      'last_refresh': lastRefreshTime.value?.toIso8601String(),
      'api_test_result': apiTestResult.value,
      'all_configs': _configService.allConfigs,
    };
  }

  /// Copie les informations de diagnostic dans le presse-papiers
  void copyDiagnosticInfo() {
    // Cette méthode pourrait être implémentée pour copier les infos de diagnostic
  }

  /// Vérifie si la configuration est prête pour la production
  bool get isProductionReady {
    return _configService.isConfigurationValid &&
        _configService.hasLikelyValidKey &&
        (apiTestResult.value ?? false);
  }

  /// Récupère le statut de la configuration sous forme de texte
  String get configStatusText {
    if (!_configService.isConfigLoaded.value) {
      return 'Configuration en cours de chargement...';
    }

    if (!_configService.isApiKeyConfigured) {
      return 'Clé API non configurée';
    }

    if (!_configService.hasLikelyValidKey) {
      return 'Format de clé API invalide';
    }

    if (!_configService.isConfigurationValid) {
      return 'Configuration incomplète';
    }

    if (apiTestResult.value == null) {
      return 'Test API non effectué';
    }

    if (apiTestResult.value == false) {
      return 'Test API échoué';
    }

    return 'Configuration valide ✅';
  }
}
