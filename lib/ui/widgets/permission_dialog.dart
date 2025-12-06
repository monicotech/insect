import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../data/services/permission_service.dart';
import '../widgets/common/action_button.dart';

/// Dialog pour gérer les permissions refusées de manière permanente
class PermissionDialog extends StatelessWidget {
  final String title;
  final String message;
  final String permissionType;
  final VoidCallback? onCancel;
  final VoidCallback? onRetry;

  const PermissionDialog({
    super.key,
    required this.title,
    required this.message,
    required this.permissionType,
    this.onCancel,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.error.withValues(alpha: 0.3)),
            ),
            child: Icon(Icons.warning_rounded, color: AppTheme.error, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(
              fontSize: 16,
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: AppTheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'permission_help_ios'.tr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _getIOSInstructions(),
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: SecondaryActionButton(
                text: 'cancel'.tr,
                onPressed: () {
                  Get.back();
                  onCancel?.call();
                },
                borderColor: AppTheme.outline,
                textColor: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ActionButton(
                text: 'open_settings'.tr,
                onPressed: () async {
                  Get.back();
                  await _openSettings();
                },
                icon: Icons.settings_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _getIOSInstructions() {
    switch (permissionType.toLowerCase()) {
      case 'photos':
        return 'permission_instructions_photos'.tr;
      case 'camera':
        return 'permission_instructions_camera'.tr;
      default:
        return 'permission_instructions_photos'.tr;
    }
  }

  Future<void> _openSettings() async {
    try {
      final permissionService = Get.find<PermissionService>();
      final success = await permissionService.openSettings();

      if (!success) {
        Get.snackbar(
          'error'.tr,
          'Impossible d\'ouvrir les paramètres',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppTheme.error,
          colorText: AppTheme.textOnPrimary,
        );
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        'Erreur lors de l\'ouverture des paramètres: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppTheme.error,
        colorText: AppTheme.textOnPrimary,
      );
    }
  }

  /// Affiche le dialog pour permission caméra refusée
  static Future<void> showCameraPermissionDenied() async {
    await Get.dialog(
      PermissionDialog(
        title: 'camera_permission_required'.tr,
        message: 'camera_permission_denied'.tr,
        permissionType: 'camera',
      ),
      barrierDismissible: false,
    );
  }

  /// Affiche le dialog pour permission photos refusée
  static Future<void> showPhotosPermissionDenied() async {
    await Get.dialog(
      PermissionDialog(
        title: 'photos_permission_required'.tr,
        message: 'photos_permission_denied'.tr,
        permissionType: 'photos',
      ),
      barrierDismissible: false,
    );
  }

  /// Affiche le dialog pour permission refusée de manière permanente
  static Future<void> showPermissionPermanentlyDenied({
    required String permissionType,
    VoidCallback? onCancel,
    VoidCallback? onRetry,
  }) async {
    await Get.dialog(
      PermissionDialog(
        title: '${permissionType}_permission_required'.tr,
        message: 'permission_permanently_denied'.tr,
        permissionType: permissionType,
        onCancel: onCancel,
        onRetry: onRetry,
      ),
      barrierDismissible: false,
    );
  }
}
