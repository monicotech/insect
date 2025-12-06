import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class FirebaseRemoteConfigService extends GetxController {
  late FirebaseRemoteConfig _remoteConfig;
  final isConfigLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initRemoteConfig();
  }

  Future<void> _initRemoteConfig() async {
    try {
      // Vérifier que Firebase est initialisé
      if (Firebase.apps.isEmpty) {
        if (kDebugMode) {
          debugPrint('⚠️ Firebase n\'est pas initialisé, impossible d\'initialiser Remote Config');
        }
        isConfigLoaded.value = false;
        return;
      }

      _remoteConfig = FirebaseRemoteConfig.instance;

      // Configuration par défaut avec toutes les valeurs nécessaires
      await _remoteConfig.setDefaults({
        'openai_key': '', // Clé API OpenAI
        'api_url':
            'https://api.openai.com/v1/chat/completions', // URL de l'API par défaut
        'api_model': 'gpt-4o', // Modèle GPT par défaut
        'api_timeout': '30', // Timeout en secondes
        'max_tokens': '2000', // Nombre maximum de tokens
        'temperature': '0.5', // Température modérée pour meilleure détection (plus créatif)
      });

      // Configuration des paramètres de fetch
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(minutes: 1),
        ),
      );

      // Récupérer les configurations
      await _remoteConfig.fetchAndActivate();
      isConfigLoaded.value = true;

      if (kDebugMode) {
        debugPrint('✅ Firebase Remote Config initialisé');
        debugPrint(
          '🔑 API Key: ${apiKey.isNotEmpty ? "Configurée" : "Non configurée"}',
        );
        debugPrint('🌐 API URL: $apiUrl');
        debugPrint('🤖 API Model: $apiModel');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Erreur lors de l\'initialisation de Remote Config: $e');
      }
      isConfigLoaded.value = false;
    }
  }

  /// Récupère la clé API OpenAI depuis Firebase Remote Config uniquement
  String get apiKey {
    if (!isConfigLoaded.value) {
      // Ne pas afficher d'avertissement si on est en train de charger
      // (évite les messages répétitifs pendant l'initialisation)
      return '';
    }

    // Récupérer la clé API depuis Firebase Remote Config uniquement
    final remoteApiKey = _remoteConfig.getString('test_key_hiba').trim();

    if (kDebugMode) {
  if (remoteApiKey.isEmpty) {
    debugPrint('⚠️ Clé api non configurée dans Firebase Remote Config');
  } else {
    debugPrint('🔐 Valeur de api: $remoteApiKey');
  }
}

    return remoteApiKey;
  }

  /// Récupère l'URL de l'API
  String get apiUrl {
    if (!isConfigLoaded.value) {
      // URL par défaut corrigée (doit pointer vers /chat/completions)
      return 'https://api.openai.com/v1/chat/completions';
    }
    final url = _remoteConfig.getString('api_url').trim();
    return url.isNotEmpty ? url : 'https://api.openai.com/v1/chat/completions';
  }

  /// Récupère le modèle GPT à utiliser
  String get apiModel {
    if (!isConfigLoaded.value) {
      return 'gpt-4o'; // Modèle par défaut
    }
    final model = _remoteConfig.getString('api_model');
    return model.isNotEmpty ? model : 'gpt-4o';
  }

  /// Récupère le timeout en secondes
  int get apiTimeout {
    if (!isConfigLoaded.value) {
      return 30; // Timeout par défaut
    }
    final timeoutStr = _remoteConfig.getString('api_timeout');
    return int.tryParse(timeoutStr) ?? 30;
  }

  /// Récupère le nombre maximum de tokens
  int get maxTokens {
    if (!isConfigLoaded.value) {
      return 2000; // Valeur par défaut
    }
    final tokensStr = _remoteConfig.getString('max_tokens');
    return int.tryParse(tokensStr) ?? 2000;
  }

  /// Récupère la température pour la créativité
  double get temperature {
    if (!isConfigLoaded.value) {
      return 0.3; // Valeur par défaut plus basse pour plus de précision
    }
    final tempStr = _remoteConfig.getString('temperature');
    return double.tryParse(tempStr) ?? 0.3;
  }

  /// Attend que Remote Config soit chargé (avec timeout) avant de faire des appels réseau
  Future<bool> ensureLoaded({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final start = DateTime.now();
    while (!isConfigLoaded.value &&
        DateTime.now().difference(start) < timeout) {
      await Future.delayed(const Duration(milliseconds: 50));
    }
    return isConfigLoaded.value;
  }

  /// Vérifie rapidement la clé API
  bool get hasLikelyValidKey => apiKey.startsWith('sk-') && apiKey.length > 40;

  /// Vérifie si la clé API est configurée dans Remote Config
  bool get isApiKeyConfigured {
    if (!isConfigLoaded.value) return false;
    final key = _remoteConfig.getString('test_key_hiba').trim();
    return key.isNotEmpty && key.startsWith('sk-');
  }

  /// Retourne le statut de la configuration Remote Config
  Map<String, dynamic> get configurationStatus {
    return {
      'remote_config_loaded': isConfigLoaded.value,
      'api_key_configured': isApiKeyConfigured,
      'api_key_valid_format': hasLikelyValidKey,
      'configuration_complete': isConfigurationValid,
    };
  }

  /// Rafraîchit la configuration depuis Firebase
  Future<void> refreshConfig() async {
    try {
      await _remoteConfig.fetchAndActivate();
      if (kDebugMode) {
        debugPrint('🔄 Configuration Remote Config mise à jour');
        debugPrint(
          '🔑 API Key: ${apiKey.isNotEmpty ? "Configurée" : "Non configurée"}',
        );
        debugPrint('🌐 API URL: $apiUrl');
        debugPrint('🤖 API Model: $apiModel');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Erreur lors du refresh de la config: $e');
      }
    }
  }

  /// Vérifie si la configuration est complète
  bool get isConfigurationValid {
    return apiKey.isNotEmpty && apiUrl.isNotEmpty && apiModel.isNotEmpty;
  }

  /// Récupère toutes les configurations sous forme de Map
  Map<String, dynamic> get allConfigs {
    if (!isConfigLoaded.value) {
      return {};
    }

    return {
      'api_key': apiKey,
      'api_url': isConfigLoaded.value
          ? _remoteConfig.getString('api_url').trim()
          : 'https://api.openai.com/v1/chat/completions',
      'api_model': apiModel,
      'api_timeout': apiTimeout,
      'max_tokens': maxTokens,
      'temperature': temperature,
    };
  }

  /// Guide pour configurer Firebase Remote Config
  void printConfigurationGuide() {
    // Configuration guide removed
  }
}
