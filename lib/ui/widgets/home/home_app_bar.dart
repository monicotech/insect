import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/home_controller.dart';
import '../../../core/theme/app_theme.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final HomeController controller;

  const HomeAppBar({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.background,
      elevation: 0,
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: AppTheme.textPrimary, size: 20),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'identify_insect'.tr,
        style: AppTheme.textTheme.titleMedium?.copyWith(
          color: AppTheme.textPrimary,
          fontWeight: FontWeight.w200,
        ),
      ),
      centerTitle: true,
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          child: Obx(
            () => Container(
              decoration: BoxDecoration(
                color: controller.isFlashOn
                    ? AppTheme.primary.withValues(alpha: 0.1)
                    : AppTheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: controller.isFlashOn
                      ? AppTheme.primary
                      : AppTheme.outline,
                ),
              ),
              child: IconButton(
                tooltip: controller.isFlashOn
                    ? 'flash_on_tooltip'.tr
                    : 'flash_off_tooltip'.tr,
                icon: Icon(
                  controller.isFlashOn
                      ? Icons.flash_on_rounded
                      : Icons.flash_off_rounded,
                  color: controller.isFlashOn
                      ? AppTheme.primary
                      : AppTheme.textSecondary,
                ),
                onPressed: controller.isCameraInitialized
                    ? () => _handleToggleFlash()
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _handleToggleFlash() async {
    final success = await controller.toggleFlash();
    if (!success && controller.errorMessage.value.isNotEmpty) {
      // Error handling without snackbar
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
