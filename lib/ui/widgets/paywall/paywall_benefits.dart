import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';

class PaywallBenefits extends StatelessWidget {
  const PaywallBenefits({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          _buildBenefit('unlimited_identifications'.tr),
          const SizedBox(height: 12),
          _buildBenefit('advanced_details'.tr),
          const SizedBox(height: 12),
          _buildBenefit('offline_mode'.tr),
          const SizedBox(height: 12),
          _buildBenefit('priority_support'.tr),
          const SizedBox(height: 12),
          _buildBenefit('expert_consultations'.tr),
          const SizedBox(height: 12),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildBenefit(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: AppTheme.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: AppTheme.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
