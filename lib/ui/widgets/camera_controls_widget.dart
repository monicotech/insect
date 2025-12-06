import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import '../../core/theme/app_theme.dart';
import 'control_button_widget.dart';
import 'capture_button_widget.dart';

/// Widget pour les contrôles de caméra (Galerie / Capture / Conseils)
class CameraControlsWidget extends StatelessWidget {
  final VoidCallback? onTakePicture;
  final VoidCallback? onPickFromGallery;
  final VoidCallback? onShowTips;

  const CameraControlsWidget({
    super.key,
    this.onTakePicture,
    this.onPickFromGallery,
    this.onShowTips,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(() {
      final isInitialized = controller.isCameraInitialized; // doit refléter un Rx
      final isProcessing = controller.isProcessing.value;
      final isCaptureEnabled = isInitialized && !isProcessing;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
          border: Border(
            top: BorderSide(color: AppTheme.outline.withValues(alpha: 0.5)),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Bouton Galerie
              ControlButtonWidget(
                icon: Icons.photo_library_rounded,
                label: 'gallery'.tr,
                onTap: isProcessing ? null : onPickFromGallery,
              ),

              // Bouton Capture (caméra)
              CaptureButtonWidget(
                isEnabled: isCaptureEnabled,
                onTap: isCaptureEnabled ? onTakePicture : null,
              ),

              // Bouton Conseils
              ControlButtonWidget(
                icon: Icons.lightbulb_outline_rounded,
                label: 'tips'.tr,
                onTap: onShowTips,
              ),
            ],
          ),
        ),
      );
    });
  }
}