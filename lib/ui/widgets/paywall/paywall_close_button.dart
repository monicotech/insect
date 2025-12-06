import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../screens/main_navigation.dart';

class PaywallCloseButton extends StatelessWidget {
  final bool showClose;

  const PaywallCloseButton({
    super.key,
    required this.showClose,
  });

  @override
  Widget build(BuildContext context) {
    if (!showClose) return const SizedBox.shrink();

    return Positioned(
      top: 16,
      right: 16,
      child: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: const EdgeInsets.all(8),
            iconSize: 24,
            onPressed: () {
              log("✅ Close button tapped - navigating to main");
              _navigateToMain();
            },
            icon: const Icon(Icons.close, color: Colors.white),
            splashColor: Colors.white.withOpacity(0.2),
            highlightColor: Colors.white.withOpacity(0.1),
          ),
        ),
      ),
    );
  }

  // Navigation centralisée
  void _navigateToMain() {
    try {
      log("🔄 Attempting navigation to MainNavigation");
      Get.offAll(() => const MainNavigation());
    } catch (e) {
      log("❌ Navigation failed: $e");
    }
  }
}