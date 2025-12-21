import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../../controllers/home_controller.dart';
import '../../../data/services/camera_service.dart';
import '../../../core/utils/logger.dart';
import '../../../core/services/revenuecat_service.dart';
import '../../screens/paywall_screen.dart';
import '../camera_preview_widget.dart';
import '../camera_loading_widget.dart';
import '../camera_controls_widget.dart';
import '../processing_overlay_widget.dart';
import '../scan_tips_dialog.dart';
import '../../screens/photo_preview_screen.dart';
import '../../screens/no_insect_detected_screen.dart';
import '../../screens/main_navigation.dart';

class HomeMainContent extends StatelessWidget {
  final HomeController controller;

  const HomeMainContent({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Zone principale avec caméra
        _buildMainContent(),

        // Overlay de traitement
        Obx(
          () => controller.isProcessing.value
              ? const ProcessingOverlayWidget()
              : const SizedBox.shrink(),
        ),

        // Contrôles en bas
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: CameraControlsWidget(
            onTakePicture: _handleTakePicture,
            onPickFromGallery: _handlePickFromGallery,
            onShowTips: _handleShowTips,
          ),
        ),
      ],
    );
  }

  /// Construit le contenu principal avec la caméra
  Widget _buildMainContent() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 160),
      child: GetBuilder<PurchaseProvider>(
        builder: (purchaseProvider) {
          // 🔍 Debug: Afficher le statut d'abonnement
          debugPrint('🔍 hasProAccess: ${purchaseProvider.hasProAccess}');
          debugPrint('🔍 isSubscribed: ${purchaseProvider.isSubscribed}');
          debugPrint('🔍 isTesterMode: ${purchaseProvider.isTesterMode}');
          debugPrint('🔍 freeTrialUsed: ${controller.freeTrialUsed.value}');
          
          // ✅ Vérifier d'abord si l'utilisateur est abonné (Pro Access)
          if (purchaseProvider.hasProAccess) {
            // Utilisateur abonné ou testeur → accès direct à la caméra
            // Ne jamais vérifier freeTrialUsed si on a hasProAccess
            return Obx(() {
              if (controller.isCameraInitialized) {
                return CameraPreviewWidget(
                  controller: Get.find<CameraService>().controller,
                  isInitialized: controller.isCameraInitialized,
                );
              } else {
                return const CameraLoadingWidget();
              }
            });
          }

          // 🔥 FREE TRIAL CAMERA CHECK — un seul accès gratuit pour non-abonnés
          // Seulement si pas d'accès Pro
          return Obx(() {
            if (controller.freeTrialUsed.value == true) {
              // Essai déjà consommé → paywall forcé
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (Get.currentRoute != '/paywall_forced') {
                  Get.to(() => const PaywallScreen(forced: true),
                      routeName: '/paywall_forced');
                }
              });
              return const SizedBox.shrink();
            }

            // 🔥 Première fois → marquer l'usage
            controller.markFreeTrialUsed();

            // --- Camera UI ---
            if (controller.isCameraInitialized) {
              return CameraPreviewWidget(
                controller: Get.find<CameraService>().controller,
                isInitialized: controller.isCameraInitialized,
              );
            } else {
              return const CameraLoadingWidget();
            }
          });
        },
      ),
    );
  }

  // Gestionnaires d'événements

  /// Gère la prise de photo
  Future<void> _handleTakePicture() async {
    try {
      HapticFeedback.mediumImpact();
      final imagePath = await controller.takePicture();
      if (imagePath != null) {
        await _showPhotoPreview(imagePath);
      } else {
        _showErrorSnackbar(controller.errorMessage.value);
      }
    } catch (e) {
      Logger.error('Error in _handleTakePicture: $e');
      _showErrorSnackbar('Erreur lors de la prise de photo');
    }
  }

  /// Gère la sélection depuis la galerie
  Future<void> _handlePickFromGallery() async {
    try {
      final imagePath = await controller.pickImageFromGallery();
      if (imagePath != null) {
        await _processImage(imagePath);
      } else if (controller.errorMessage.value.isNotEmpty) {
        _showErrorSnackbar(controller.errorMessage.value);
      }
    } catch (e) {
      Logger.error('Error in _handlePickFromGallery: $e');
      _showErrorSnackbar('Erreur lors de la sélection d\'image');
    }
  }

  /// Gère l'affichage des conseils
  void _handleShowTips() {
    ScanTipsDialog.show();
  }

  /// Affiche l'aperçu de la photo
  Future<void> _showPhotoPreview(String imagePath) async {
    await Get.to(
      () => PhotoPreviewScreen(
        imagePath: imagePath,
        onRetake: () => Get.back(),
        onConfirm: () async {
          Get.back();
          await _processImage(imagePath);
        },
      ),
      transition: Transition.fadeIn,
      duration: const Duration(milliseconds: 300),
    );
  }

  /// Traite l'image pour l'identification
  Future<void> _processImage(String imagePath) async {
    try {
      final success = await controller.identifyInsect(imagePath);

      if (success) {
        // Navigation vers l'historique (index 0)
        Get.offAll(() => const MainNavigation(initialIndex: 0));
      } else {
        final errorMessage = controller.errorMessage.value.isNotEmpty
            ? controller.errorMessage.value
            : 'no_insect_detected_message'.tr;

        Get.to(
          () => NoInsectDetectedScreen(
            imagePath: imagePath,
            message: errorMessage,
          ),
        );
      }
    } catch (e) {
      Logger.error('Error processing image: $e');
      _showErrorSnackbar('Erreur pendant le traitement');
    }
  }

  /// Affiche un message d'erreur
  void _showErrorSnackbar(String message) {
    if (message.isEmpty) return;
    Get.snackbar(
      'Erreur',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 3),
    );
  }
}