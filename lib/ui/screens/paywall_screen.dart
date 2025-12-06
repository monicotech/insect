import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/services/revenuecat_service.dart';

import 'main_navigation.dart';
import '../widgets/paywall/paywall_background.dart';
import '../widgets/paywall/paywall_close_button.dart';
import '../widgets/paywall/paywall_benefits.dart';
import '../widgets/tester_dialogue.dart';
import '../../core/theme/app_theme.dart';
import '../widgets/paywall/paywall_pricing.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// Paywall écran avec prix dynamiques RevenueCat.
class PaywallScreen extends StatefulWidget {
  /// Quand [forced] est true, on n'affiche pas le bouton de fermeture
  /// et on bloque le back (obligatoire d'acheter ou d'être testeur/premium).
  final bool forced;
  const PaywallScreen({super.key, this.forced = false});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  /// 0 = Weekly, 1 = Monthly, 2 = Yearly (Annual)
  int selectedPlan = 0;
  bool _isPurchasing = false;
  int _titleClickCount = 0;
  final PurchaseProvider _purchaseProvider = Get.find<PurchaseProvider>();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
      ),
    );

    return WillPopScope(
      onWillPop: () async => !widget.forced, // ❌ back désactivé si forced
      child: Scaffold(
        body: Stack(
          children: [
            // 1) Fond
            const PaywallBackground(),

            // 2) Contenu scrollable (au milieu du stack)
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: IntrinsicHeight(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Header + benefits
                            Padding(
                              padding: const EdgeInsets.only(top: 32),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    child: GestureDetector(
                                      onTap: _handleTitleTap,
                                      child: Text(
                                        'app_title'.tr,
                                        textAlign: TextAlign.center,
                                        style: AppTheme.textTheme.displayMedium?.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 20),
                                    child: PaywallBenefits(),
                                  ),
                                ],
                              ),
                            ),

                            // Section prix dynamiques RevenueCat
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: GetBuilder<PurchaseProvider>(
                                init: _purchaseProvider,
                                builder: (pp) {
                                  if (pp.isLoading) {
                                    return const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 32),
                                      child: Center(
                                        child: CircularProgressIndicator(color: Colors.white),
                                      ),
                                    );
                                  }

                                  // Si pas de packages, afficher un bouton retry
                                  if (pp.packages.isEmpty) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 32),
                                      child: Column(
                                        children: [
                                          Text(
                                            pp.errorMessage ?? 'Unable to load subscription options',
                                            style: AppTheme.textTheme.bodyMedium?.copyWith(
                                              color: Colors.white.withValues(alpha: 0.8),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: 16),
                                          ElevatedButton.icon(
                                            onPressed: () => pp.reloadOfferings(),
                                            icon: const Icon(Icons.refresh),
                                            label: const Text('Retry'),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppTheme.primary,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }

                                  // Fallbacks par défaut
                                  String weeklyPrice = '7,99';
                                  String yearlyPrice = '34,99';

                                  // On construit une map par type
                                  final packages = pp.packages;
                                  Package? weeklyPkg;
                                  Package? yearlyPkg;

                                  for (final p in packages) {
                                    switch (p.packageType) {
                                      case PackageType.weekly:
                                        weeklyPkg = p;
                                        break;
                                      case PackageType.annual:
                                        yearlyPkg = p;
                                        break;
                                      default:
                                        break;
                                    }
                                  }

                                  if (weeklyPkg != null) {
                                    weeklyPrice = weeklyPkg.storeProduct.priceString;
                                  }
                                  if (yearlyPkg != null) {
                                    yearlyPrice = yearlyPkg.storeProduct.priceString;
                                  }

                                  return PaywallPricing(
                                    selectedPlan: selectedPlan,
                                    onPlanSelected: (i) => setState(() => selectedPlan = i),
                                    onSubscribe: _handleSubscribe,
                                    onRestore: _handleRestorePurchases,
                                    weeklyPrice: weeklyPrice,
                                    yearlyPrice: yearlyPrice,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // 3) Bouton de fermeture AU-DESSUS du contenu
            PaywallCloseButton(showClose: !widget.forced),

            // 4) Overlay d’achat AU-DESSUS DE TOUT (désactive close pendant l’achat)
            if (_isPurchasing) _buildPurchasingOverlay(),
          ],
        ),
      ),
    );
  }

  void _handleTitleTap() {
    _titleClickCount++;
    if (_titleClickCount >= 5) {
      _titleClickCount = 0; // Reset counter
      _showTesterDialog();
    }
  }

  void _showTesterDialog() {
    Get.dialog(
      const TesterModeDialog(),
      barrierDismissible: false,
    );
  }

  Future<void> _handleSubscribe() async {
    if (_isPurchasing) return;
    setState(() => _isPurchasing = true);

    try {
      final packages = _purchaseProvider.packages;
      debugPrint('📦 Available packages: ${packages.length}');
      
      if (packages.isEmpty) {
        debugPrint('❌ No packages available');
        _showErrorDialog('Error', 'No subscription packages available. Please check your internet connection.');
        return;
      }

      // Récupère les packages par type
      // UI: selectedPlan 0 = Weekly, selectedPlan 1 = Yearly
      Package? weeklyPkg;
      Package? yearlyPkg;

      for (final p in packages) {
        debugPrint('📦 Package: ${p.packageType.name} - ${p.storeProduct.priceString}');
        switch (p.packageType) {
          case PackageType.weekly:
            weeklyPkg = p;
            break;
          case PackageType.annual:
            yearlyPkg = p;
            break;
          default:
            break;
        }
      }

      // Sélectionne le bon package selon l'UI (0 = weekly, 1 = yearly)
      Package? selectedPackage;
      if (selectedPlan == 0 && weeklyPkg != null) {
        selectedPackage = weeklyPkg;
      } else if (selectedPlan == 1 && yearlyPkg != null) {
        selectedPackage = yearlyPkg;
      } else {
        // Fallback: prend le premier disponible
        selectedPackage = weeklyPkg ?? yearlyPkg ?? packages.first;
      }

      debugPrint('✅ Selected package: ${selectedPackage.packageType.name}');
      await _purchaseProvider.buyPackage(selectedPackage);
      // La navigation est gérée dans buyPackage
    } catch (e, stackTrace) {
      debugPrint('❌ Subscribe error: $e');
      debugPrint('📍 Stack trace: $stackTrace');
      
      // Message d'erreur plus détaillé
      String errorMessage = 'Something went wrong. Please try again.';
      if (e.toString().contains('cancelled') || e.toString().contains('Cancelled')) {
        // L'utilisateur a annulé - pas besoin d'afficher d'erreur
        return;
      }
      _showErrorDialog('Error', errorMessage);
    } finally {
      if (mounted) setState(() => _isPurchasing = false);
    }
  }

  Future<void> _handleRestorePurchases() async {
    try {
      await _purchaseProvider.restorePurchases();

      if (_purchaseProvider.isSubscribed) {
        if (!mounted) return;
        Get.snackbar(
          'Success',
          'Purchases restored successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAll(() => const MainNavigation());
      } else {
        if (!mounted) return;
        Get.snackbar(
          'No Purchases Found',
          'No active subscriptions to restore.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      _showErrorDialog('Error', 'Failed to restore purchases. Please try again.');
    }
  }

  void _showErrorDialog(String title, String message) {
    Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [TextButton(onPressed: () => Get.back(), child: const Text('OK'))],
      ),
    );
  }

  Widget _buildPurchasingOverlay() {
    return Positioned.fill(
      child: Container(
        color: Colors.black54,
        child: const Center(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text('Processing purchase...'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}