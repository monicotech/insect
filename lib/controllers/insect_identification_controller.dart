import 'package:get/get.dart';
import '../data/models/identification_result.dart';
import '../data/models/insect_model.dart';
import '../data/repositories/identification_repository.dart';
import '../data/repositories/insect_repository.dart';
import '../ui/screens/main_navigation.dart';
import 'library_controller.dart';

class InsectIdentificationController extends GetxController {
  late IdentificationRepository _identificationRepository;
  late InsectRepository _insectRepository;

  // États observables
  final RxBool isIdentifying = false.obs;
  final RxBool hasResult = false.obs;
  final Rx<IdentificationResult?> currentResult = Rx<IdentificationResult?>(
    null,
  );
  final RxString errorMessage = ''.obs;
  final RxDouble progress = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _identificationRepository = Get.find<IdentificationRepository>();
    _insectRepository = Get.find<InsectRepository>();
  }

  /// Identifie un insecte à partir d'une image
  Future<bool> identifyInsectFromImage(String imagePath) async {
    try {
      // Réinitialiser l'état
      _resetState();
      isIdentifying.value = true;
      progress.value = 0.1;

      progress.value = 0.3;

      // Appeler le repository d'identification
      final result = await _identificationRepository.identifyInsectFromImage(
        imagePath,
      );
      progress.value = 0.8;

      if (result != null) {
        // Mettre à jour le chemin de l'image
        currentResult.value = result.copyWith(imagePath: imagePath);
        hasResult.value = true;
        progress.value = 1.0;

        // Ajouter automatiquement à l'historique
        await _addToHistory(result.copyWith(imagePath: imagePath));

        return true;
      } else {
        errorMessage.value = 'Aucun insecte détecté dans l\'image';
        return false;
      }
    } catch (e) {
      // Gestion d'erreur plus spécifique
      String userFriendlyMessage = _getErrorMessage(e);
      errorMessage.value = userFriendlyMessage;
      return false;
    } finally {
      isIdentifying.value = false;
      progress.value = 0.0;
    }
  }

  /// Identifie un insecte avec le mode forcé (plus agressif)
  Future<bool> identifyInsectForced(String imagePath) async {
    try {
      // Réinitialiser l'état
      _resetState();
      isIdentifying.value = true;
      progress.value = 0.1;

      progress.value = 0.3;

      // Appeler le repository avec le mode forcé
      final result = await _identificationRepository
          .identifyInsectFromImageForced(imagePath);
      progress.value = 0.8;

      if (result != null) {
        // Mettre à jour le chemin de l'image
        currentResult.value = result.copyWith(imagePath: imagePath);
        hasResult.value = true;
        progress.value = 1.0;

        // Ajouter automatiquement à l'historique
        await _addToHistory(result.copyWith(imagePath: imagePath));

        // Naviguer vers l'écran de résultats
        Get.offAll(() => const MainNavigation(initialIndex: 0));

        return true;
      } else {
        errorMessage.value = 'Aucun insecte détecté même en mode forcé';

        return false;
      }
    } catch (e) {
      // Gestion d'erreur plus spécifique pour le mode forcé
      String userFriendlyMessage = _getErrorMessage(e);
      errorMessage.value = 'Mode forcé - $userFriendlyMessage';
      return false;
    } finally {
      isIdentifying.value = false;
      progress.value = 0.0;
    }
  }

  /// Teste la connexion à l'API
  Future<bool> testApiConnection() async {
    try {
      // Test via repository
      final config = await _identificationRepository.getConfigInfo();
      return config.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Récupère les informations de configuration
  Future<Map<String, dynamic>> get configInfo async =>
      await _identificationRepository.getConfigInfo();

  /// Rafraîchit la configuration Firebase Remote Config
  Future<void> refreshConfig() async {
    try {
      await _identificationRepository.refreshConfig();
    } catch (e) {
      // Error handling without debug print
    }
  }

  /// Réinitialise l'état du contrôleur
  void _resetState() {
    hasResult.value = false;
    currentResult.value = null;
    errorMessage.value = '';
    progress.value = 0.0;
  }

  /// Efface le résultat actuel
  void clearResult() {
    _resetState();
  }

  /// Ajoute automatiquement le résultat d'identification à l'historique
  Future<void> _addToHistory(IdentificationResult result) async {
    try {
      // Convertir IdentificationResult en InsectModel
      final insectModel = InsectModel.fromIdentificationResult(result);

      // Ajouter à l'historique via repository
      await _insectRepository.addToHistory(insectModel);

      // Notifier le LibraryController pour rafraîchir l'historique
      try {
        final libraryController = Get.find<LibraryController>();
        await libraryController.loadHistory();
      } catch (e) {
        // LibraryController non trouvé
      }
    } catch (e) {
      // Erreur lors de l'ajout à l'historique
    }
  }

  /// Convertit les erreurs techniques en messages utilisateur compréhensibles
  String _getErrorMessage(dynamic error) {
    final errorString = error.toString().toLowerCase();

    if (errorString.contains('connection reset') ||
        errorString.contains('connection refused') ||
        errorString.contains('socket')) {
      return 'Problème de connexion réseau. Vérifiez votre connexion internet et réessayez.';
    }

    if (errorString.contains('timeout')) {
      return 'La requête a pris trop de temps. Vérifiez votre connexion et réessayez.';
    }

    if (errorString.contains('unauthorized') || errorString.contains('401')) {
      return 'Problème d\'authentification avec le service d\'IA. Contactez le support.';
    }

    if (errorString.contains('rate limit') || errorString.contains('429')) {
      return 'Trop de requêtes. Attendez quelques instants avant de réessayer.';
    }

    if (errorString.contains('server error') || errorString.contains('500')) {
      return 'Problème temporaire du service. Réessayez dans quelques instants.';
    }

    if (errorString.contains('network is unreachable')) {
      return 'Aucune connexion internet disponible. Vérifiez votre connexion.';
    }

    // Message générique pour les autres erreurs
    return 'Erreur lors de l\'identification. Vérifiez votre connexion et réessayez.';
  }
}
