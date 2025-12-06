import 'package:get/get.dart';
import '../camera_service.dart';
import '../permission_service.dart';
import '../image_picker_service.dart';
import '../../../core/utils/logger.dart';

/// Service centralisé pour la gestion des fonctionnalités de l'appareil
/// Responsabilité : Coordination des services liés à l'appareil (caméra, permissions, etc.)
class DeviceService extends GetxController {
  late final CameraService _cameraService;
  late final PermissionService _permissionService;
  late final ImagePickerService _imagePickerService;

  // États observables
  final RxBool isInitialized = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeServices();
  }

  /// Initialise tous les services de l'appareil
  Future<void> _initializeServices() async {
    try {
      _cameraService = Get.find<CameraService>();
      _permissionService = Get.find<PermissionService>();
      _imagePickerService = Get.find<ImagePickerService>();

      isInitialized.value = true;
      Logger.info('DeviceService initialized successfully');
    } catch (e) {
      Logger.error('Error initializing DeviceService: $e');
      errorMessage.value =
          'Erreur d\'initialisation des services de l\'appareil';
    }
  }

  /// Vérifie et demande toutes les permissions nécessaires
  Future<bool> checkAndRequestPermissions() async {
    try {
      final cameraPermission = await _permissionService
          .requestCameraPermission();
      final photosPermission = await _permissionService
          .requestPhotosPermission();

      return cameraPermission && photosPermission;
    } catch (e) {
      Logger.error('Error checking permissions: $e');
      errorMessage.value = 'Erreur lors de la vérification des permissions';
      return false;
    }
  }

  /// Initialise la caméra
  Future<bool> initializeCamera() async {
    try {
      return await _cameraService.initializeCamera();
    } catch (e) {
      Logger.error('Error initializing camera: $e');
      errorMessage.value = 'Erreur lors de l\'initialisation de la caméra';
      return false;
    }
  }

  /// Prend une photo avec la caméra
  Future<String?> takePicture() async {
    try {
      return await _cameraService.takePicture();
    } catch (e) {
      Logger.error('Error taking picture: $e');
      errorMessage.value = 'Erreur lors de la prise de photo';
      return null;
    }
  }

  /// Sélectionne une image depuis la galerie
  Future<String?> pickImageFromGallery() async {
    try {
      return await _imagePickerService.pickImageFromGallery();
    } catch (e) {
      Logger.error('Error picking image from gallery: $e');
      errorMessage.value = 'Erreur lors de la sélection d\'image';
      return null;
    }
  }

  /// Libère les ressources de la caméra
  Future<void> disposeCamera() async {
    try {
      await _cameraService.disposeCamera();
    } catch (e) {
      Logger.error('Error disposing camera: $e');
    }
  }

  /// Efface les erreurs
  void clearError() {
    errorMessage.value = '';
  }

  // Getters pour accéder aux services individuels si nécessaire
  CameraService get cameraService => _cameraService;
  PermissionService get permissionService => _permissionService;
  ImagePickerService get imagePickerService => _imagePickerService;
}
