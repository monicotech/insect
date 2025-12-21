import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/services/revenuecat_service.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import 'package:insect_id/ui/screens/main_navigation.dart';
import 'package:insect_id/controllers/home_controller.dart';

class TesterModeDialog extends StatefulWidget {
  const TesterModeDialog({super.key});

  @override
  State<TesterModeDialog> createState() => _TesterModeDialogState();
}

class _TesterModeDialogState extends State<TesterModeDialog> {
  final TextEditingController _passwordController = TextEditingController();
  final PurchaseProvider _purchaseProvider = Get.find<PurchaseProvider>();
  bool _isLoading = false;

  Future<void> _enableTesterMode() async {
    if (_passwordController.text.trim() != '1155') {
      Get.snackbar(
        'Error',
        'Incorrect password',
        backgroundColor: AppTheme.error.withValues(alpha: 0.9),
        colorText: AppTheme.textOnPrimary,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(AppTheme.spacingMd),
        borderRadius: AppTheme.radiusLg,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _purchaseProvider.enableTesterMode();
      
      // Réinitialiser freeTrialUsed dans HomeController si disponible
      try {
        final homeController = Get.find<HomeController>();
        homeController.resetFreeTrialUsed();
      } catch (e) {
        // HomeController n'est peut-être pas encore initialisé, ce n'est pas grave
        debugPrint('HomeController not found, skipping freeTrialUsed reset: $e');
      }
      
      // Ferme le dialog
      if (Get.isDialogOpen == true) Get.back();

      Get.snackbar(
        'Success',
        'Tester mode activated!',
        backgroundColor: AppTheme.success.withValues(alpha: 0.9),
        colorText: AppTheme.textOnPrimary,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(AppTheme.spacingMd),
        borderRadius: AppTheme.radiusLg,
        duration: const Duration(seconds: 2),
      );

      // 👉 Redirection demandée
      Get.offAll(() => const MainNavigation());
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to activate tester mode',
        backgroundColor: AppTheme.error.withValues(alpha: 0.9),
        colorText: AppTheme.textOnPrimary,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(AppTheme.spacingMd),
        borderRadius: AppTheme.radiusLg,
        duration: const Duration(seconds: 2),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
      ),
      backgroundColor: AppTheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                CupertinoIcons.lock_shield_fill,
                color: AppTheme.primary,
                size: 32,
              ),
            ),
            SizedBox(height: AppTheme.spacingLg),
            Text(
              'Tester Mode',
              style: AppTheme.textTheme.headlineSmall,
            ),
            SizedBox(height: AppTheme.spacingSm),
            Text(
              'Enter password to unlock premium features',
              textAlign: TextAlign.center,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            SizedBox(height: AppTheme.spacingLg),
            TextField(
              controller: _passwordController,
              obscureText: true,
              textAlign: TextAlign.center,
              style: AppTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: 4,
                color: AppTheme.textPrimary,
              ),
              decoration: AppTheme.inputDecoration(hintText: '••••'),
              onSubmitted: (_) => _enableTesterMode(),
            ),
            SizedBox(height: AppTheme.spacingLg),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: Get.back,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppTheme.spacingMd,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                      ),
                      backgroundColor: AppTheme.surfaceContainer,
                    ),
                    child: Text(
                      'Cancel',
                      style: AppTheme.textTheme.labelLarge?.copyWith(
                        color: AppTheme.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppTheme.spacingSm),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _enableTesterMode,
                    style: AppTheme.primaryButtonStyle,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(
                            'Activate',
                            style: AppTheme.textTheme.labelLarge?.copyWith(
                              color: AppTheme.textOnPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }
}