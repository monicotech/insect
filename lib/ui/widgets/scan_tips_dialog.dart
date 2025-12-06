import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';

/// Dialog pour afficher les conseils de scan
/// Responsabilité : Interface utilisateur pour les conseils d'expert
class ScanTipsDialog extends StatelessWidget {
  const ScanTipsDialog({super.key});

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
              color: AppTheme.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppTheme.secondary.withValues(alpha: 0.3),
              ),
            ),
            child: Icon(
              Icons.lightbulb_outline_rounded,
              color: AppTheme.secondary,
              size: 26,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'expert_tips'.tr,
            style: AppTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTipItem(
            icon: Icons.center_focus_strong_rounded,
            title: 'optimal_framing'.tr,
            description: 'optimal_framing_desc'.tr,
            color: AppTheme.primary,
          ),
          const SizedBox(height: 24),
          _buildTipItem(
            icon: Icons.wb_sunny_rounded,
            title: 'natural_light'.tr,
            description: 'natural_light_desc'.tr,
            color: AppTheme.secondary,
          ),
          const SizedBox(height: 24),
          _buildTipItem(
            icon: Icons.zoom_in_rounded,
            title: 'perfect_distance'.tr,
            description: 'perfect_distance_desc'.tr,
            color: AppTheme.tertiary,
          ),
          const SizedBox(height: 24),
          _buildTipItem(
            icon: Icons.tune_rounded,
            title: 'maximum_stability'.tr,
            description: 'maximum_stability_desc'.tr,
            color: AppTheme.primary,
          ),
        ],
      ),
      actions: [
        Container(
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.surface,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            child: Text(
              'understood'.tr,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
        ),
      ],
    );
  }

  /// Construit un élément de conseil
  Widget _buildTipItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Méthode statique pour afficher le dialog
  static Future<void> show() async {
    await Get.dialog(const ScanTipsDialog(), barrierDismissible: true);
  }
}
