import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import '../../controllers/settings_controller.dart';
import 'language_selection_screen.dart';

class SimpleSettingsScreen extends StatelessWidget {
  const SimpleSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<SettingsController>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'settings'.tr,
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Section principale
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.settings, size: 48, color: AppTheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      'app_settings'.tr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'configure_experience'.tr,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Options de paramètres
              Obx(
                () => _buildSettingItem(
                  icon: Icons.language,
                  title: 'language'.tr,
                  subtitle: settingsController.currentLanguageName,
                  onTap: () {
                    Get.to(() => const LanguageSelectionScreen());
                  },
                ),
              ),

              const SizedBox(height: 16),

              _buildSettingItem(
                icon: Icons.privacy_tip_outlined,
                title: 'privacy'.tr,
                subtitle: 'privacy_policy'.tr,
                onTap: () {
                  settingsController.openPrivacyPolicy();
                },
              ),

              const SizedBox(height: 16),

              _buildSettingItem(
                icon: Icons.description_outlined,
                title: 'terms_of_service'.tr,
                subtitle: 'terms_and_conditions'.tr,
                onTap: () {
                  settingsController.openTermsOfService();
                },
              ),

              const SizedBox(height: 16),

              _buildSettingItem(
                icon: Icons.contact_support_outlined,
                title: 'contact_us'.tr,
                subtitle: 'support_assistance'.tr,
                onTap: () {
                  settingsController.openContactUs();
                },
              ),

              const SizedBox(height: 16),

              _buildSettingItem(
                icon: Icons.info,
                title: 'about'.tr,
                subtitle: 'app_information'.tr,
                onTap: () {
                  settingsController.showAppInfo();
                },
              ),

              const SizedBox(height: 40),

              // Version info moved to bottom
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  children: [
                    Divider(color: AppTheme.border.withValues(alpha: 0.3)),
                    const SizedBox(height: 12),
                    Text(
                      'app_title'.tr,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${'version'.tr} 1.0.0',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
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
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppTheme.textSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
