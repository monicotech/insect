import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/ui/screens/paywall_screen.dart';
import '../data/services/camera_service.dart';
import '../data/services/permission_service.dart';
import '../data/services/image_picker_service.dart';
import '../data/services/firebase_remote_config_service.dart';
import 'insect_identification_controller.dart';
import '../core/utils/logger.dart';
import '../core/services/revenuecat_service.dart';
import 'package:get_storage/get_storage.dart';

class HomeController extends GetxController {
  // Services
  late final CameraService _cameraService;
  late final PermissionService _permissionService;
  late final ImagePickerService _imagePickerService;
  late final FirebaseRemoteConfigService _configService;
  late final InsectIdentificationController _identificationController;

  // Billing
  late final PurchaseProvider _purchaseProvider;

  // UI state
  final RxBool isProcessing = false.obs;
  final RxDouble identificationProgress = 0.0.obs;
  final RxString errorMessage = ''.obs;
  final RxBool showTips = false.obs;

  bool get isCameraInitialized => _cameraService.isInitialized.value;
  bool get isFlashOn => _cameraService.isFlashOn.value;
  bool get hasAllPermissions => _permissionService.hasAllRequiredPermissions;

  final box = GetStorage();
  RxBool freeTrialUsed = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
    // Si on est en mode testeur, ne pas charger freeTrialUsed (ou le réinitialiser)
    if (_purchaseProvider.hasProAccess) {
      freeTrialUsed.value = false;
      box.write('freeTrialUsed', false);
    } else {
      freeTrialUsed.value = box.read('freeTrialUsed') ?? false;
    }
    _initializeCamera();
  }

  void markFreeTrialUsed() {
    freeTrialUsed.value = true;
    box.write('freeTrialUsed', true);
  }

  /// Réinitialise l'essai gratuit (utilisé quand on active le mode testeur)
  void resetFreeTrialUsed() {
    freeTrialUsed.value = false;
    box.write('freeTrialUsed', false);
  }

  @override
  void onClose() {
    _cameraService.disposeCamera();
    super.onClose();
  }

  void _initializeServices() {
    try {
      _cameraService = Get.find<CameraService>();
      _permissionService = Get.find<PermissionService>();
      _imagePickerService = Get.find<ImagePickerService>();
      _configService = Get.find<FirebaseRemoteConfigService>();
      _identificationController = Get.find<InsectIdentificationController>();
      _purchaseProvider = Get.find<PurchaseProvider>();

      Logger.info('HomeController services initialized successfully');
    } catch (e) {
      Logger.error('Error initializing HomeController services: $e');
      errorMessage.value = 'Erreur d\'initialisation des services';
    }
  }

  Future<void> _initializeCamera() async {
    try {
      clearError();

      if (!await _permissionService.requestCameraPermission()) {
        Logger.info('Camera permission denied - dialog shown to user');
        return;
      }

      final success = await _cameraService.initializeCamera();
      if (!success) {
        errorMessage.value = _cameraService.errorMessage.value;
      }
    } catch (e) {
      Logger.error('Error in HomeController camera initialization: $e');
      errorMessage.value = 'Erreur lors de l\'initialisation de la caméra';
    }
  }

  Future<String?> takePicture() async {
    if (!isCameraInitialized) {
      errorMessage.value = 'Caméra non initialisée';
      return null;
    }
    try {
      clearError();
      Logger.info('Taking picture...');
      final imagePath = await _cameraService.takePicture();
      if (imagePath != null) {
        Logger.info('Picture taken successfully');
        return imagePath;
      } else {
        errorMessage.value = _cameraService.errorMessage.value;
        return null;
      }
    } catch (e) {
      Logger.error('Error taking picture in HomeController: $e');
      errorMessage.value = 'Erreur lors de la prise de photo';
      return null;
    }
  }

  Future<String?> pickImageFromGallery() async {
    try {
      clearError();
      if (!await _permissionService.requestPhotosPermission()) {
        Logger.info('Photos permission denied - dialog shown to user');
        return null;
      }
      Logger.info('Picking image from gallery...');
      final imagePath = await _imagePickerService.pickImageFromGallery();
      if (imagePath != null) {
        Logger.info('Image selected from gallery');
        return imagePath;
      } else {
        Logger.info('No image selected');
        return null;
      }
    } catch (e) {
      Logger.error('Error picking image from gallery in HomeController: $e');
      errorMessage.value = 'Erreur lors de la sélection d\'image';
      return null;
    }
  }

  /// ✅ Nouvelle logique: 3 identifications gratuites pour non-premium/non-testeur.
  /// À la 4e tentative, paywall forcé (sans close).
  Future<bool> identifyInsect(String imagePath) async {
    try {
      isProcessing.value = true;
      identificationProgress.value = 0.0;
      clearError();

      // --- PAYWALL GUARD avec quota ---
      if (!_purchaseProvider.hasProAccess &&
          _purchaseProvider.freeIdentificationsUsed >= PurchaseProvider.freeLimit) {
        // Ouvre le paywall FORCÉ si le quota est épuisé
        if (Get.currentRoute != '/paywall_forced') {
          Get.to(() => const PaywallScreen(forced: true), routeName: '/paywall_forced');
        }
        return false;
      }
      // ----------------------

      Logger.info('Starting insect identification...');
      _simulateProgress();

      final success = await _identificationController.identifyInsectFromImage(imagePath);

      if (success) {
        identificationProgress.value = 1.0;
        Logger.info('Insect identification successful');

        // Incrémenter la conso gratuite UNIQUEMENT si non-pro et non-testeur
        if (!_purchaseProvider.hasProAccess) {
          await _purchaseProvider.incrementFreeIdentification();
        }
        return true;
      } else {
        errorMessage.value = _identificationController.errorMessage.value.isNotEmpty
            ? _identificationController.errorMessage.value
            : 'Aucun insecte détecté dans cette image';
        Logger.warning('Insect identification failed: ${errorMessage.value}');
        return false;
      }
    } catch (e) {
      Logger.error('Error during insect identification: $e');
      errorMessage.value = 'Erreur lors de l\'identification: $e';
      return false;
    } finally {
      isProcessing.value = false;
      identificationProgress.value = 0.0;
    }
  }

  Future<bool> toggleFlash() async {
    if (!isCameraInitialized) {
      errorMessage.value = 'camera_not_initialized'.tr;
      return false;
    }
    try {
      clearError();
      final success = await _cameraService.toggleFlash();
      if (!success) {
        errorMessage.value = _cameraService.errorMessage.value;
      }
      return success;
    } catch (e) {
      Logger.error('Error toggling flash in HomeController: $e');
      errorMessage.value = 'flash_toggle_error'.tr;
      return false;
    }
  }

  Future<void> handleAppLifecycleChange(AppLifecycleState state) async {
    await _cameraService.handleAppLifecycleChange(state);
  }

  void clearError() {
    errorMessage.value = '';
    _cameraService.clearError();
  }

  void toggleTips() {
    showTips.value = !showTips.value;
  }

  bool get isConfigValid {
    try {
      return _configService.isConfigurationValid;
    } catch (e) {
      return false;
    }
  }

  Map<String, dynamic> get configInfo {
    try {
      return {
        'config_loaded': _configService.isConfigLoaded.value,
        'config_valid': _configService.isConfigurationValid,
        'api_url': _configService.apiUrl,
        'api_model': _configService.apiModel,
      };
    } catch (e) {
      return {'config_loaded': false, 'config_valid': false, 'error': e.toString()};
    }
  }

  void _simulateProgress() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (isProcessing.value) identificationProgress.value = 0.3;
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      if (isProcessing.value) identificationProgress.value = 0.6;
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (isProcessing.value) identificationProgress.value = 0.9;
    });
  }
}