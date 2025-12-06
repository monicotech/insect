import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_review/in_app_review.dart';
import '../../../controllers/settings_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../screens/language_selection_screen.dart';

class SettingsSections extends StatelessWidget {
  final SettingsController settingsController;

  const SettingsSections({
    super.key,
    required this.settingsController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Section Général
        _buildSectionHeader('general'.tr),
        const SizedBox(height: 12),

        // Langue
        _buildSettingsTile(
          icon: Icons.language,
          title: 'language'.tr,
          subtitle: Obx(() => Text(settingsController.currentLanguageName)),
          onTap: () => Get.to(() => const LanguageSelectionScreen()),
        ),

        const SizedBox(height: 24),

        // Section Confidentialité
        _buildSectionHeader('privacy'.tr),
        const SizedBox(height: 12),

        // Politique de confidentialité
        _buildSettingsTile(
          icon: Icons.privacy_tip,
          title: 'privacy_policy'.tr,
          subtitle: Text('privacy_policy_description'.tr),
          onTap: () {
            settingsController.openPrivacyPolicy();
          },
        ),

        // Conditions d'utilisation
        _buildSettingsTile(
          icon: Icons.description,
          title: 'terms_of_service'.tr,
          subtitle: Text('terms_description'.tr),
          onTap: () {
            settingsController.openTermsOfService();
          },
        ),

        const SizedBox(height: 24),

        // Section Contact
        _buildSectionHeader('contact'.tr),
        const SizedBox(height: 12),

        // Contact Us
        _buildSettingsTile(
          icon: Icons.contact_support,
          title: 'contact_us'.tr,
          subtitle: Text('contact_us_description'.tr),
          onTap: () {
            settingsController.openContactUs();
          },
        ),

        const SizedBox(height: 24),

        // Section À propos
        _buildSectionHeader('about'.tr),
        const SizedBox(height: 12),

        // Rate App
        _buildSettingsTile(
          icon: Icons.star_rate,
          title: 'rate_app'.tr,
          subtitle: Text('rate_app_description'.tr),
          onTap: () => _handleRateApp(),
        ),

        // Version de l'app
        _buildSettingsTile(
          icon: Icons.info,
          title: 'app_version'.tr,
          subtitle: const Text('1.0.0'),
          onTap: null,
        ),
      ],
    );
  }

  /// Gère la demande de notation de l'application
  Future<void> _handleRateApp() async {
    try {
      final InAppReview inAppReview = InAppReview.instance;

      // Vérifier si la review in-app est disponible
      if (await inAppReview.isAvailable()) {
        // Demander une review in-app (plus fluide pour l'utilisateur)
        await inAppReview.requestReview();

        // Review requested without snackbar
      } else {
        // Si la review in-app n'est pas disponible, ouvrir l'App Store/Play Store
        await inAppReview.openStoreListing();
      }
    } catch (e) {
      // En cas d'erreur, afficher un message d'information
      Get.snackbar(
        'information'.tr,
        'rating_error_message'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppTheme.warning.withValues(alpha: 0.1),
        colorText: AppTheme.warning,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        icon: Icon(Icons.info_outline, color: AppTheme.warning),
        duration: const Duration(seconds: 4),
      );
    }
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title,
        style: AppTheme.textTheme.titleSmall?.copyWith(
          color: AppTheme.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required Widget subtitle,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.border.withValues(alpha: 0.5),
          width: 0.5,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 20),
        ),
        title: Text(
          title,
          style: AppTheme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: subtitle,
        trailing: onTap != null
            ? Icon(Icons.chevron_right, color: AppTheme.textSecondary)
            : null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
