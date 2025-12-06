import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import '../../controllers/insect_identification_controller.dart';

/// Overlay widget displayed during image processing
class ProcessingOverlayWidget extends StatelessWidget {
  final Color backgroundColor;

  const ProcessingOverlayWidget({
    super.key,
    this.backgroundColor = AppTheme.background,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<InsectIdentificationController>();

    return Positioned.fill(
      child: Container(
        color: backgroundColor.withValues(alpha: 0.95),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.all(32),
            decoration: AppTheme.iosCardDecoration,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated insect icon
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.8, end: 1.2),
                  duration: const Duration(milliseconds: 1000),
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.bug_report,
                          size: 40,
                          color: AppTheme.primary,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'analysis_in_progress'.tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'ai_identifying'.tr,
                  style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 24),
                // Progress bar
                Obx(
                  () => Column(
                    children: [
                      LinearProgressIndicator(
                        value: controller.progress.value,
                        backgroundColor: AppTheme.outline.withValues(
                          alpha: 0.3,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${(controller.progress.value * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
