import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../../core/utils/logger.dart';

/// Service dédié à la gestion de la caméra
/// Responsabilité unique : gestion complète de la caméra
class CameraService extends GetxService {
  // États observables
  final RxBool isInitialized = false.obs;
  final RxBool isInitializing = false.obs;
  final RxBool isFlashOn = false.obs;
  final RxString errorMessage = ''.obs;

  // Instance de la caméra
  CameraController? _controller;
  CameraController? get controller => _controller;

  // Configuration
  static const Duration _initTimeout = Duration(seconds: 10);
  static const ResolutionPreset _defaultResolution = ResolutionPreset.high;

  @override
  void onClose() {
    disposeCamera();
    super.onClose();
  }

  /// Initialise la caméra avec gestion d'erreurs robuste
  Future<bool> initializeCamera() async {
    if (isInitializing.value) {
      Logger.warning('Camera initialization already in progress');
      return false;
    }

    try {
      isInitializing.value = true;
      errorMessage.value = '';
      Logger.info('Starting camera initialization');

      // Récupérer les caméras disponibles
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw CameraException(
          'NO_CAMERAS',
          'Aucune caméra disponible sur cet appareil',
        );
      }

      // Sélectionner la caméra arrière (préférée pour l'identification)
      final selectedCamera = _selectBestCamera(cameras);
      Logger.info(
        'Selected camera: ${selectedCamera.name} (${selectedCamera.lensDirection})',
      );

      // Disposer de l'ancien contrôleur
      await _disposeCurrentController();

      // Créer et initialiser le nouveau contrôleur
      _controller = CameraController(
        selectedCamera,
        _defaultResolution,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg, // Meilleure compatibilité iOS
      );

      // Initialiser avec timeout
      await _controller!.initialize().timeout(
        _initTimeout,
        onTimeout: () => throw CameraException(
          'TIMEOUT',
          'Timeout lors de l\'initialisation de la caméra',
        ),
      );

      isInitialized.value = _controller!.value.isInitialized;
      Logger.info('Camera initialized successfully: ${isInitialized.value}');

      return isInitialized.value;
    } on CameraException catch (e) {
      final message = 'Erreur caméra: ${e.description}';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return false;
    } catch (e) {
      final message = 'Erreur inattendue lors de l\'initialisation: $e';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return false;
    } finally {
      isInitializing.value = false;
    }
  }

  /// Prend une photo et retourne le chemin du fichier
  Future<String?> takePicture() async {
    if (!isInitialized.value || _controller == null) {
      errorMessage.value = 'Caméra non initialisée';
      Logger.error('Attempted to take picture with uninitialized camera');
      return null;
    }

    try {
      Logger.info('Taking picture...');

      // Désactiver temporairement le flash pour la photo si activé
      final wasFlashOn = isFlashOn.value;
      if (wasFlashOn) {
        await _controller!.setFlashMode(FlashMode.auto);
      }

      // Prendre la photo
      final XFile picture = await _controller!.takePicture();

      // Restaurer l'état du flash
      if (wasFlashOn) {
        await _controller!.setFlashMode(FlashMode.torch);
      }

      Logger.info('Picture taken successfully: ${picture.path}');
      return picture.path;
    } on CameraException catch (e) {
      final message = 'Erreur lors de la prise de photo: ${e.description}';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return null;
    } catch (e) {
      final message = 'Erreur inattendue lors de la prise de photo: $e';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return null;
    }
  }

  /// Bascule l'état du flash
  Future<bool> toggleFlash() async {
    if (!isInitialized.value || _controller == null) {
      Logger.warning('Attempted to toggle flash with uninitialized camera');
      return false;
    }

    try {
      final newFlashMode = isFlashOn.value ? FlashMode.off : FlashMode.torch;
      await _controller!.setFlashMode(newFlashMode);

      // Petite pause pour vérifier que le mode a été appliqué (iOS)
      await Future.delayed(const Duration(milliseconds: 100));

      isFlashOn.value = !isFlashOn.value;
      Logger.info('Flash toggled: ${isFlashOn.value ? "ON" : "OFF"}');
      return true;
    } on CameraException catch (e) {
      final message = 'Erreur lors du changement de flash: ${e.description}';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return false;
    } catch (e) {
      final message = 'Erreur inattendue lors du changement de flash: $e';
      errorMessage.value = message;
      Logger.error(message, error: e);
      return false;
    }
  }

  /// Dispose la caméra proprement
  Future<void> disposeCamera() async {
    await _disposeCurrentController();
    isInitialized.value = false;
    isFlashOn.value = false;
    errorMessage.value = '';
    Logger.info('Camera disposed');
  }

  /// Réinitialise la caméra
  Future<bool> resetCamera() async {
    Logger.info('Resetting camera...');
    await disposeCamera();
    return await initializeCamera();
  }

  /// Efface les messages d'erreur
  void clearError() {
    errorMessage.value = '';
  }

  /// Gestion du cycle de vie de l'application
  Future<void> handleAppLifecycleChange(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        // Disposer la caméra quand l'app passe en arrière-plan (requis iOS)
        await disposeCamera();
        Logger.info('Camera disposed due to app lifecycle: $state');
        break;
      case AppLifecycleState.resumed:
        // Réinitialiser la caméra quand l'app revient au premier plan
        if (!isInitialized.value) {
          await initializeCamera();
          Logger.info('Camera reinitialized due to app resume');
        }
        break;
    }
  }

  // Méthodes privées

  /// Sélectionne la meilleure caméra disponible
  CameraDescription _selectBestCamera(List<CameraDescription> cameras) {
    // Préférer la caméra arrière pour l'identification d'insectes
    for (final camera in cameras) {
      if (camera.lensDirection == CameraLensDirection.back) {
        return camera;
      }
    }
    // Fallback sur la première caméra disponible
    return cameras.first;
  }

  /// Dispose le contrôleur actuel proprement
  Future<void> _disposeCurrentController() async {
    if (_controller != null) {
      try {
        await _controller!.dispose();
      } catch (e) {
        Logger.error('Error disposing camera controller: $e');
      } finally {
        _controller = null;
      }
    }
  }
}
