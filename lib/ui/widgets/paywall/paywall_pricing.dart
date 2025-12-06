import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_theme.dart';

class PaywallPricing extends StatelessWidget {
  final int selectedPlan;
  final Function(int) onPlanSelected;
  final VoidCallback onSubscribe;
  final VoidCallback onRestore;

  final String weeklyLabel;
  final String yearlyLabel;
  final String weeklyPrice;
  final String yearlyPrice;

  const PaywallPricing({
    super.key,
    required this.selectedPlan,
    required this.onPlanSelected,
    required this.onSubscribe,
    required this.onRestore,
    this.weeklyLabel = 'weekly',
    this.yearlyLabel = 'yearly',
    required this.weeklyPrice,
    required this.yearlyPrice,
  });

  bool get isYearly => selectedPlan == 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // WEEKLY (avec espace fantôme pour aligner)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 14), // 🟢 magic fix
                  child: _buildPricingOption(
                    index: 0,
                    title: weeklyLabel.tr.toUpperCase(),
                    price: weeklyPrice,
                    isSelected: selectedPlan == 0,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // YEARLY + BADGE en overlay
              Expanded(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // CARD YEARLY
                    Padding(
                      padding: const EdgeInsets.only(top: 14), // 🟢 même top padding
                      child: _buildPricingOption(
                        index: 1,
                        title: yearlyLabel.tr.toUpperCase(),
                        price: yearlyPrice,
                        isSelected: selectedPlan == 1,
                      ),
                    ),

                    // BADGE positionné au-dessus
                    Positioned(
                      top: -14,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8ABB6C),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'three_days_free'.tr,
                            style: AppTheme.textTheme.labelLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// CTA dynamique
          SizedBox(
            width: double.infinity,
            height: 75,
            child: ElevatedButton(
              onPressed: onSubscribe,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                elevation: 0,
              ),
              child: Text(
                (isYearly ? 'start_free_trial' : 'subscribe_now')
                    .tr
                    .toUpperCase(),
                style: AppTheme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          Text(
            'no_commitment'.tr,
            style: AppTheme.textTheme.bodyLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 25),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'subscription_terms'.tr,
              style: AppTheme.textTheme.bodySmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 16),

          // Privacy Policy, Terms of Use & Restore purchases links
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            runSpacing: 4,
            children: [
              GestureDetector(
                onTap: () => _launchUrl('https://qualitechapps.com/privacy-policy'),
                child: Text(
                  'privacy_policy'.tr,
                  style: AppTheme.textTheme.labelMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ),
              Text(
                '•',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 10,
                ),
              ),
              GestureDetector(
                onTap: () => _launchUrl('https://qualitechapps.com/terms-of-use'),
                child: Text(
                  'terms_of_service'.tr,
                  style: AppTheme.textTheme.labelMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ),
              Text(
                '•',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 10,
                ),
              ),
              GestureDetector(
                onTap: onRestore,
                child: Text(
                  'restore_purchases'.tr,
                  style: AppTheme.textTheme.labelMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildPricingOption({
    required int index,
    required String title,
    required String price,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onPlanSelected(index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF8ABB6C).withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF8ABB6C).withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.2),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: AppTheme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              price,
              style: AppTheme.textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
