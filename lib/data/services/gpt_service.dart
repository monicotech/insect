import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/identification_result.dart';
import 'firebase_remote_config_service.dart';
import '../../controllers/settings_controller.dart';

class GPTService extends GetxController {
  late FirebaseRemoteConfigService _configService;

  @override
  void onInit() {
    super.onInit();
    // Récupérer le service de configuration Firebase
    _configService = Get.find<FirebaseRemoteConfigService>();
  }

  /// Identifie un insecte à partir d'une image
  Future<IdentificationResult?> identifyInsectFromImage(
    String imagePath,
  ) async {
    return _identifyInsectWithPrompt(imagePath, false);
  }

  /// Identifie un insecte avec un prompt plus agressif (mode forcé)
  Future<IdentificationResult?> identifyInsectFromImageForced(
    String imagePath,
  ) async {
    return _identifyInsectWithPrompt(imagePath, true);
  }

  /// Méthode interne pour l'identification avec différents niveaux d'agressivité
  Future<IdentificationResult?> _identifyInsectWithPrompt(
    String imagePath,
    bool forcedMode,
  ) async {
    try {
      // Vérifier que la configuration est valide
      if (!_configService.isConfigurationValid) {
        return null;
      }

      // Encoder l'image en base64
      final imageBytes = await File(imagePath).readAsBytes();
      final base64Image = base64Encode(imageBytes);

      // Préparer la requête
      final requestBody = _buildRequestBody(base64Image, forcedMode);

      // Envoyer la requête à l'API
      final response = await _sendRequest(requestBody);

      if (response == null) {
        return null;
      }

      // Parser la réponse
      final result = _parseResponse(response);

      return result;
    } catch (e) {
      return null;
    }
  }

  /// Construit le corps de la requête pour l'API OpenAI
  Map<String, dynamic> _buildRequestBody(String base64Image, bool forcedMode) {
    return {
      'model': _configService.apiModel,
      'messages': [
        {
          'role': 'user',
          'content': [
            {'type': 'text', 'text': _buildPrompt(forcedMode)},
            {
              'type': 'image_url',
              'image_url': {
                'url': 'data:image/jpeg;base64,$base64Image',
                'detail': 'high',
              },
            },
          ],
        },
      ],
      'max_tokens': _configService.maxTokens,
      'temperature': _configService.temperature,
    };
  }

  /// Construit le prompt pour l'identification d'insectes dans la langue de l'app
  String _buildPrompt(bool forcedMode) {
    // Obtenir la langue actuelle de l'application
    String currentLanguage = 'en'; // Par défaut anglais
    try {
      final settingsController = Get.find<SettingsController>();
      currentLanguage = settingsController.currentLanguage.value;
      if (currentLanguage.isEmpty) {
        currentLanguage = 'en';
      }
    } catch (_) {
      // Si le SettingsController n'est pas disponible, utiliser la locale GetX
      currentLanguage = Get.locale?.languageCode ?? 'en';
    }

    return forcedMode ? _buildForcedPrompt(currentLanguage) : _buildNormalPrompt(currentLanguage);
  }

  /// Prompt "forced mode" dans la langue spécifiée
  String _buildForcedPrompt(String language) {
    final languageInstruction = _getLanguageInstruction(language);
    
    return '''
FORCED INSECT ANALYSIS — The user insists there is an insect in this image.

ULTRA-AGGRESSIVE INSTRUCTIONS:
- Assume there is VERY LIKELY an insect in this image.
- Examine EVERY pixel, EVERY shadow, and EVERY suspicious shape.
- Look for fragments of insects (antennae, legs, wings), partial bodies, silhouettes, reflections.
- Even a blurry spot or small black dot could be an insect — analyze carefully.
- FORCE an identification even with very low confidence (0.1–0.3).
- If you truly cannot determine the species, return "Unidentified insect" with an appropriately low confidence.

$languageInstruction

IMPORTANT: Respond ONLY with a valid JSON object, with NO markdown, NO ```json, NO ``` and NO extra text.

Exact JSON structure to use:

{
  "insect_detected": true,
  "name": "Common name of the insect",
  "scientific_name": "Scientific name",
  "genus": "Genus",
  "family": "Family",
  "common_name": "Alternative common name",
  "impact_on_organisms": {
    "humans": "Detailed impact on humans (beneficial/harmful/neutral)",
    "animals": "Impact on animals (predation, symbiosis, etc.)",
    "insects": "Impact on other insects (competition, predation)"
  },
  "size_at_different_ages": {
    "larva": "Larval size with unit (e.g., 2–5 mm)",
    "juvenile": "Juvenile size with unit (e.g., 5–8 mm)",
    "adult": "Adult size with unit (e.g., 8–12 mm)"
  },
  "global_distribution": "Detailed global geographic distribution (continents, countries, climate regions)",
  "active_seasons": "Detailed activity seasons (spring, summer, autumn, winter, reproduction)",
  "habitats": "Detailed preferred habitats (forest, garden, house, water, etc.)",
  "diet": "Detailed diet and feeding habits (what it eats, how it feeds)",
  "description": "Detailed description (appearance, behavior, ecology, role in ecosystem)",
  "control_methods": "Detailed control methods if harmful (biological, mechanical, chemical)",
  "prevention": "Detailed prevention methods (habitat, barriers, repellents)",
  "safety_advice": "Detailed safety advice if dangerous (first aid, precautions, when to consult)",
  "interesting_facts": "Interesting facts (unique behavior, adaptations, ecological role)",
  "conservation_status": "Conservation status (common, rare, threatened, etc.)",
  "ecological_importance": "Ecological importance (pollination, decomposition, food chain)",
  "confidence": 0.95
}

If you are absolutely certain there is NO insect/arachnid/arthropod visible at all, reply with: {"insect_detected": false}
Otherwise, prefer detection with a lower confidence rather than missing it.
''';
  }

  /// Prompt "normal mode" dans la langue spécifiée
  String _buildNormalPrompt(String language) {
    final languageInstruction = _getLanguageInstruction(language);
    
    return '''
You are an expert entomologist with EXTREMELY sensitive insect detection capabilities. Analyze this image with MAXIMUM attention to detect and identify ANY insects present.

CRITICAL DETECTION RULES - READ CAREFULLY:
1. ASSUME there IS an insect in this image unless you are 100% ABSOLUTELY CERTAIN there is NOTHING that could be an insect.
2. Examine EVERY SINGLE PIXEL systematically: top to bottom, left to right, including:
   - Blurry areas, shadows, dark spots, reflections
   - Edges, corners, background elements
   - Small dots, specks, or unusual shapes
   - Partial bodies, fragments, or silhouettes
3. Look for ANY indication of insect presence:
   - Antennae (even partial), legs (even one), wings (even folded)
   - Segmented body parts, compound eyes, exoskeleton texture
   - Insect-like shapes, patterns, or structures
   - Movement blur that could indicate an insect
4. Consider ALL insect types: flies, mosquitoes, ants, bees, wasps, butterflies, moths, beetles, spiders, mites, ticks, aphids, caterpillars, etc.
5. Even if the insect is:
   - Very small, blurry, or out of focus
   - Partially hidden or obscured
   - Dead, crushed, or damaged
   - In an unusual position or angle
   - Only partially visible (just a leg, wing, or antenna)
   → STILL attempt identification with appropriate confidence (even 0.2-0.4 is acceptable)

$languageInstruction

CRITICAL: Respond ONLY with a valid JSON object, with NO markdown, NO ```json, NO ``` and NO extra text.

Exact JSON structure to use:

{
  "insect_detected": true,
  "name": "Common name of the insect",
  "scientific_name": "Scientific name",
  "genus": "Genus",
  "family": "Family",
  "common_name": "Alternative common name",
  "impact_on_organisms": {
    "humans": "Detailed impact on humans (beneficial/harmful/neutral)",
    "animals": "Impact on animals (predation, symbiosis, etc.)",
    "insects": "Impact on other insects (competition, predation)"
  },
  "size_at_different_ages": {
    "larva": "Larval size with unit (e.g., 2–5 mm)",
    "juvenile": "Juvenile size with unit (e.g., 5–8 mm)",
    "adult": "Adult size with unit (e.g., 8–12 mm)"
  },
  "global_distribution": "Detailed global geographic distribution (continents, countries, climate regions)",
  "active_seasons": "Detailed activity seasons (spring, summer, autumn, winter, reproduction)",
  "habitats": "Detailed preferred habitats (forest, garden, house, water, etc.)",
  "diet": "Detailed diet and feeding habits (what it eats, how it feeds)",
  "description": "Detailed description (appearance, behavior, ecology, role in ecosystem)",
  "control_methods": "Detailed control methods if harmful (biological, mechanical, chemical)",
  "prevention": "Detailed prevention methods (habitat, barriers, repellents)",
  "safety_advice": "Detailed safety advice if dangerous (first aid, precautions, when to consult)",
  "interesting_facts": "Interesting facts (unique behavior, adaptations, ecological role)",
  "conservation_status": "Conservation status (common, rare, threatened, etc.)",
  "ecological_importance": "Ecological importance (pollination, decomposition, food chain)",
  "confidence": 0.7
}

ABSOLUTE RULE: You MUST respond with {"insect_detected": false} ONLY if:
- The image is completely blank/empty
- The image shows ONLY text, drawings, or non-photographic content
- You are 100% ABSOLUTELY CERTAIN there is NO insect, arachnid, or arthropod of ANY kind

If you see ANYTHING that could POSSIBLY be an insect (even with 20-30% confidence), you MUST identify it rather than returning false. It is BETTER to identify with low confidence than to miss an insect.
''';
  }

  /// Envoie la requête à l'API OpenAI avec retry automatique
  Future<Map<String, dynamic>?> _sendRequest(
    Map<String, dynamic> requestBody,
  ) async {
    const maxRetries = 3;
    const baseDelay = Duration(seconds: 1);

    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      try {
        final headers = {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${_configService.apiKey}',
          'User-Agent': 'InsectID-Flutter/1.0.0',
        };

        final client = http.Client();

        try {
          final response = await client
              .post(
                Uri.parse(_configService.apiUrl),
                headers: headers,
                body: jsonEncode(requestBody),
              )
              .timeout(
                Duration(seconds: _configService.apiTimeout),
                onTimeout: () {
                  throw Exception(
                    'Timeout de ${_configService.apiTimeout}s dépassé',
                  );
                },
              );

          if (response.statusCode == 200) {
            return jsonDecode(response.body) as Map<String, dynamic>;
          } else {
            // Retry pour certains codes d'erreur
            if (attempt < maxRetries && _shouldRetry(response.statusCode)) {
              final delay = baseDelay * attempt;
              await Future.delayed(delay);
              continue;
            }
            return null;
          }
        } finally {
          client.close();
        }
      } catch (e) {
        // Retry pour les erreurs réseau
        if (attempt < maxRetries && _shouldRetryOnException(e)) {
          final delay = baseDelay * attempt;
          await Future.delayed(delay);
          continue;
        }
      }
    }

    return null;
  }

  /// Détermine si on doit retry selon le code de statut HTTP
  bool _shouldRetry(int statusCode) {
    return statusCode == 429 || // Rate limit
        statusCode == 500 || // Server error
        statusCode == 502 || // Bad gateway
        statusCode == 503 || // Service unavailable
        statusCode == 504; // Gateway timeout
  }

  /// Détermine si on doit retry selon le type d'exception
  bool _shouldRetryOnException(dynamic exception) {
    final errorString = exception.toString().toLowerCase();
    return errorString.contains('connection reset') ||
        errorString.contains('connection refused') ||
        errorString.contains('network is unreachable') ||
        errorString.contains('timeout') ||
        errorString.contains('socket') ||
        errorString.contains('handshake');
  }

  /// Parse la réponse de l'API OpenAI
  IdentificationResult? _parseResponse(Map<String, dynamic> response) {
    try {
      // Extraire le contenu de la réponse
      final choices = response['choices'] as List<dynamic>?;
      if (choices == null || choices.isEmpty) {
        return null;
      }

      final message = choices[0]['message'] as Map<String, dynamic>?;
      if (message == null) {
        return null;
      }

      final content = message['content'] as String?;
      if (content == null || content.isEmpty) {
        return null;
      }

      // Nettoyer le contenu en supprimant d'éventuelles balises markdown renvoyées par le modèle
      String cleanContent = content.trim();

      if (cleanContent.startsWith('```json')) {
        cleanContent = cleanContent.substring(7);
      }
      if (cleanContent.startsWith('```')) {
        cleanContent = cleanContent.substring(3);
      }
      if (cleanContent.endsWith('```')) {
        cleanContent = cleanContent.substring(0, cleanContent.length - 3);
      }

      cleanContent = cleanContent.trim();

      // Parser le JSON de la réponse
      final jsonResponse = jsonDecode(cleanContent) as Map<String, dynamic>;

      // Log de débogage pour voir la réponse complète
      if (kDebugMode) {
        debugPrint('🔍 API Response: $jsonResponse');
      }

      // Vérifier si un insecte a été détecté
      final insectDetected = jsonResponse['insect_detected'] as bool? ?? false;
      
      if (kDebugMode) {
        debugPrint('🔍 Insect detected: $insectDetected');
        if (!insectDetected) {
          debugPrint('⚠️ API returned insect_detected: false');
        }
      }
      
      if (!insectDetected) {
        return null;
      }

      // Créer le résultat d'identification
      return IdentificationResult.fromJson(jsonResponse);
    } catch (e) {
      return null;
    }
  }

  /// Génère les instructions de langue pour le prompt
  String _getLanguageInstruction(String language) {
    switch (language) {
      case 'fr':
        return '''
LANGUAGE INSTRUCTION: Respond in French. All text content in the JSON response (name, description, habitats, etc.) should be in French. Use proper French terminology for scientific and common names when available.
''';
      case 'es':
        return '''
LANGUAGE INSTRUCTION: Respond in Spanish. All text content in the JSON response (name, description, habitats, etc.) should be in Spanish. Use proper Spanish terminology for scientific and common names when available.
''';
      case 'en':
      default:
        return '''
LANGUAGE INSTRUCTION: Respond in English. All text content in the JSON response should be in English.
''';
    }
  }

  /// Teste la génération de prompt dans la langue spécifiée
  String testPromptGeneration({String? locale, bool forcedMode = false}) {
    final language = locale ?? 'en';
    return forcedMode ? _buildForcedPrompt(language) : _buildNormalPrompt(language);
  }

  /// Teste la connexion à l'API avec retry
  Future<bool> testApiConnection() async {
    try {
      if (!_configService.isConfigurationValid) {
        return false;
      }

      // Requête de test simple
      final testBody = {
        'model': _configService.apiModel,
        'messages': [
          {
            'role': 'user',
            'content': 'Reply with "test" to verify connectivity.',
          },
        ],
        'max_tokens': 10,
      };

      // Utiliser la même méthode de retry que pour les requêtes normales
      final response = await _sendRequest(testBody);
      final success = response != null;

      return success;
    } catch (e) {
      return false;
    }
  }

  /// Récupère les informations de configuration actuelles
  Map<String, dynamic> get configInfo {
    return {
      'api_url': _configService.apiUrl,
      'api_model': _configService.apiModel,
      'api_timeout': _configService.apiTimeout,
      'max_tokens': _configService.maxTokens,
      'temperature': _configService.temperature,
      'has_api_key': _configService.apiKey.isNotEmpty,
      'config_loaded': _configService.isConfigLoaded.value,
      'config_valid': _configService.isConfigurationValid,
    };
  }
}