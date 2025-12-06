import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/utils/logger.dart';
import '../../ui/widgets/permission_dialog.dart';

/// Service dédié à la gestion des permissions
/// Responsabilité unique : gestion centralisée de toutes les permissions
class PermissionService extends GetxService {
  // États observables des permissions
  final RxBool hasCameraPermission = false.obs;
  final RxBool hasStoragePermission = false.obs;
  final RxBool hasPhotosPermission = false.obs;

  @override
  void onInit() {
    super.onInit();
    _checkAllPermissions();
  }

  /// Vérifie toutes les permissions au démarrage
  Future<void> _checkAllPermissions() async {
    await Future.wait([
      _checkCameraPermission(),
      _checkStoragePermission(),
      _checkPhotosPermission(),
    ]);
  }

  /// Demande la permission caméra
  Future<bool> requestCameraPermission() async {
    try {
      Logger.info('Requesting camera permission...');

      final status = await Permission.camera.request();
      hasCameraPermission.value = status == PermissionStatus.granted;

      Logger.info('Camera permission: ${_statusToString(status)}');

      // Si la permission est refusée de manière permanente, afficher le dialog
      if (status == PermissionStatus.permanentlyDenied) {
        Logger.warning(
          'Camera permission permanently denied - user needs to enable it manually in settings',
        );
        await _showPermissionPermanentlyDeniedDialog('camera');
      }

      return hasCameraPermission.value;
    } catch (e) {
      Logger.error('Error requesting camera permission: $e');
      return false;
    }
  }

  /// Demande la permission de stockage
  /// Note: Pour Android 13+, cette permission n'est plus nécessaire pour les photos
  Future<bool> requestStoragePermission() async {
    try {
      Logger.info('Requesting storage permission...');

      final status = await Permission.storage.request();
      hasStoragePermission.value = status == PermissionStatus.granted;

      Logger.info('Storage permission: ${_statusToString(status)}');

      // Si la permission est refusée de manière permanente, informer l'utilisateur
      if (status == PermissionStatus.permanentlyDenied) {
        Logger.warning(
          'Storage permission permanently denied - user needs to enable it manually in settings',
        );
      }

      return hasStoragePermission.value;
    } catch (e) {
      Logger.error('Error requesting storage permission: $e');
      return false;
    }
  }

  /// Demande la permission d'accès aux photos
  Future<bool> requestPhotosPermission() async {
    try {
      Logger.info('Requesting photos permission...');

      final status = await Permission.photos.request();
      hasPhotosPermission.value = status == PermissionStatus.granted;

      Logger.info('Photos permission: ${_statusToString(status)}');

      // Si la permission est refusée de manière permanente, afficher le dialog
      if (status == PermissionStatus.permanentlyDenied) {
        Logger.warning(
          'Photos permission permanently denied - user needs to enable it manually in settings',
        );
        await _showPermissionPermanentlyDeniedDialog('photos');
      }

      return hasPhotosPermission.value;
    } catch (e) {
      Logger.error('Error requesting photos permission: $e');
      return false;
    }
  }

  /// Vérifie la permission caméra
  Future<bool> _checkCameraPermission() async {
    try {
      final status = await Permission.camera.status;
      hasCameraPermission.value = status == PermissionStatus.granted;
      return hasCameraPermission.value;
    } catch (e) {
      Logger.error('Error checking camera permission: $e');
      return false;
    }
  }

  /// Vérifie la permission de stockage
  Future<bool> _checkStoragePermission() async {
    try {
      final status = await Permission.storage.status;
      hasStoragePermission.value = status == PermissionStatus.granted;
      return hasStoragePermission.value;
    } catch (e) {
      Logger.error('Error checking storage permission: $e');
      return false;
    }
  }

  /// Vérifie la permission d'accès aux photos
  Future<bool> _checkPhotosPermission() async {
    try {
      final status = await Permission.photos.status;
      hasPhotosPermission.value = status == PermissionStatus.granted;
      return hasPhotosPermission.value;
    } catch (e) {
      Logger.error('Error checking photos permission: $e');
      return false;
    }
  }

  /// Demande toutes les permissions nécessaires pour l'app
  Future<bool> requestAllRequiredPermissions() async {
    Logger.info('Requesting all required permissions...');

    final results = await Future.wait([
      requestCameraPermission(),
      requestPhotosPermission(),
    ]);

    final allGranted = results.every((granted) => granted);
    Logger.info('All permissions granted: $allGranted');

    return allGranted;
  }

  /// Vérifie si toutes les permissions requises sont accordées
  bool get hasAllRequiredPermissions {
    return hasCameraPermission.value && hasPhotosPermission.value;
  }

  /// Ouvre les paramètres de l'application
  Future<bool> openSettings() async {
    try {
      Logger.info('Opening app settings...');
      return await openAppSettings();
    } catch (e) {
      Logger.error('Error opening app settings: $e');
      return false;
    }
  }

  /// Obtient le statut détaillé d'une permission
  Future<PermissionStatus> getPermissionStatus(Permission permission) async {
    try {
      return await permission.status;
    } catch (e) {
      Logger.error('Error getting permission status: $e');
      return PermissionStatus.denied;
    }
  }

  /// Vérifie si une permission est définitivement refusée
  Future<bool> isPermissionPermanentlyDenied(Permission permission) async {
    try {
      final status = await permission.status;
      return status == PermissionStatus.permanentlyDenied;
    } catch (e) {
      Logger.error('Error checking if permission is permanently denied: $e');
      return false;
    }
  }

  /// Obtient un message d'erreur approprié pour une permission refusée
  String getPermissionDeniedMessage(Permission permission) {
    switch (permission) {
      case Permission.camera:
        return 'L\'accès à la caméra est nécessaire pour identifier les insectes. '
            'Veuillez autoriser l\'accès dans les paramètres.';
      case Permission.photos:
        return 'L\'accès aux photos est nécessaire pour sélectionner des images. '
            'Veuillez autoriser l\'accès dans les paramètres.';
      case Permission.storage:
        return 'L\'accès au stockage est nécessaire pour sauvegarder vos identifications. '
            'Veuillez autoriser l\'accès dans les paramètres.';
      default:
        return 'Cette permission est nécessaire pour le bon fonctionnement de l\'application. '
            'Veuillez l\'autoriser dans les paramètres.';
    }
  }

  /// Rafraîchit le statut de toutes les permissions
  Future<void> refreshPermissions() async {
    Logger.info('Refreshing all permissions...');
    await _checkAllPermissions();
  }

  // Méthodes utilitaires privées

  /// Convertit un PermissionStatus en string lisible
  String _statusToString(PermissionStatus status) {
    switch (status) {
      case PermissionStatus.granted:
        return 'granted';
      case PermissionStatus.denied:
        return 'denied';
      case PermissionStatus.restricted:
        return 'restricted';
      case PermissionStatus.limited:
        return 'limited';
      case PermissionStatus.permanentlyDenied:
        return 'permanently denied';
      default:
        return 'unknown';
    }
  }

  /// Affiche le dialog pour permission refusée de manière permanente
  Future<void> _showPermissionPermanentlyDeniedDialog(
    String permissionType,
  ) async {
    await PermissionDialog.showPermissionPermanentlyDenied(
      permissionType: permissionType,
    );
  }
}
