import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:insect_id/ui/screens/main_navigation.dart';

class PurchaseProvider extends GetxController {
  static const String _prefsTesterKey = 'isTesterMode';
  static const String _prefsFreeCountKey = 'freeIdentCount';

  /// Limite gratuite
  static const int freeLimit = 3;

  bool isSubscribed = false;
  bool isLoading = true;
  String? errorMessage;
  bool isTesterMode = false;

  int _freeIdentificationsUsed = 0;

  Offerings? _offerings;
  List<Package> _packages = [];

  List<Package> get packages => _packages;
  Offerings? get offerings => _offerings;

  int get freeIdentificationsUsed => _freeIdentificationsUsed;

  /// Accès Pro si abonnement actif OU tester mode
  bool get hasProAccess => isSubscribed || isTesterMode;

  /// Le paywall ne doit s’afficher que si pas d’accès Pro
  bool get shouldShowPaywall => !hasProAccess;

  Future<void> initialize() async {
    try {
      isLoading = true;
      update();

      await _loadTesterMode();
      await _loadFreeCount();

      await Purchases.configure(
        PurchasesConfiguration(
          Platform.isIOS
              ? "appl_bpYPFTaVFyAZWuHunTTSGQRDKBT"
              : "goog_kcirOwZlnJWfyNSqObvfKxgsRtk",
        ),
      );

      await fetchSubscriptionStatus();
      await _loadOfferings();

      Purchases.addCustomerInfoUpdateListener((customerInfo) async {
        isSubscribed = customerInfo.entitlements.active.isNotEmpty;
        // Si on devient premium, on reset le compteur gratuit
        if (isSubscribed) {
          await _resetFreeCount();
        }
        update();
      });

      errorMessage = null;
    } catch (e) {
      errorMessage = "Check your network connection.";
      debugPrint("PurchaseProvider initialize error: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> _loadTesterMode() async {
    final prefs = await SharedPreferences.getInstance();
    isTesterMode = prefs.getBool(_prefsTesterKey) ?? false;
    debugPrint("Tester mode loaded: $isTesterMode");
  }

  Future<void> _saveTesterMode() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefsTesterKey, isTesterMode);
  }

  Future<void> enableTesterMode() async {
    isTesterMode = true;
    await _saveTesterMode();
    // Réinitialiser le compteur gratuit quand on active le mode testeur
    await _resetFreeCount();
    update();
    debugPrint("Tester mode enabled");
  }

  Future<void> disableTesterMode() async {
    isTesterMode = false;
    await _saveTesterMode();
    update();
    debugPrint("Tester mode disabled");
  }

  Future<void> _loadFreeCount() async {
    final prefs = await SharedPreferences.getInstance();
    _freeIdentificationsUsed = prefs.getInt(_prefsFreeCountKey) ?? 0;
    debugPrint("Free identifications used loaded: $_freeIdentificationsUsed");
  }

  Future<void> _persistFreeCount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsFreeCountKey, _freeIdentificationsUsed);
  }

  Future<void> _resetFreeCount() async {
    _freeIdentificationsUsed = 0;
    await _persistFreeCount();
  }

  /// À appeler après une identification RÉUSSIE pour un utilisateur non premium/non-testeur
  Future<void> incrementFreeIdentification() async {
    _freeIdentificationsUsed = (_freeIdentificationsUsed + 1).clamp(0, freeLimit * 10);
    await _persistFreeCount();
    update();
  }

  Future<void> fetchSubscriptionStatus() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      isSubscribed = customerInfo.entitlements.active.isNotEmpty;
      // si premium -> reset compteur
      if (isSubscribed) {
        await _resetFreeCount();
      }
      update();
    } catch (e) {
      debugPrint("Error retrieving subscription status: $e");
    }
  }

  Future<void> _loadOfferings() async {
    try {
      debugPrint("🔄 Loading RevenueCat offerings...");
      final offerings = await Purchases.getOfferings();
      _offerings = offerings;

      debugPrint("📦 All offerings: ${offerings.all.keys.toList()}");

      if (offerings.all.isEmpty) {
        debugPrint("❌ No offerings available");
        errorMessage = "No subscription offers available. Check App Store Connect configuration.";
        _packages = [];
        update();
        return;
      }

      // Essayer d'abord "unlimited", puis "default", puis current
      Offering? targetOffering = offerings.getOffering("unlimited");
      targetOffering ??= offerings.getOffering("default");
      targetOffering ??= offerings.current;
      
      debugPrint("🎯 Target offering: ${targetOffering?.identifier}");
      
      if (targetOffering != null) {
        debugPrint("📋 Offering details:");
        debugPrint("   - Identifier: ${targetOffering.identifier}");
        debugPrint("   - Server description: ${targetOffering.serverDescription}");
        debugPrint("   - Available packages: ${targetOffering.availablePackages.length}");
        
        // Log details of each package
        for (var package in targetOffering.availablePackages) {
          debugPrint("   📦 Package: ${package.identifier}");
          debugPrint("      - Type: ${package.packageType.name}");
          debugPrint("      - Product ID: ${package.storeProduct.identifier}");
          debugPrint("      - Price: ${package.storeProduct.priceString}");
          debugPrint("      - Title: ${package.storeProduct.title}");
        }
        
        // Log all products in the offering
        if (targetOffering.availablePackages.isEmpty) {
          debugPrint("⚠️ Offering '${targetOffering.identifier}' exists but has no packages");
          debugPrint("💡 This usually means:");
          debugPrint("   - Products in RevenueCat don't match App Store Connect");
          debugPrint("   - Products are not yet approved in App Store Connect");
          debugPrint("   - Bundle ID mismatch between RevenueCat and App Store Connect");
        }
      } else {
        debugPrint("❌ No offering found with identifier 'unlimited' or 'default'");
        debugPrint("📋 Available offerings: ${offerings.all.keys.toList()}");
      }

      if (targetOffering != null && targetOffering.availablePackages.isNotEmpty) {
        _packages = targetOffering.availablePackages;
        debugPrint("✅ Packages loaded: ${_packages.map((p) => '${p.packageType.name}:${p.storeProduct.priceString}').toList()}");
        errorMessage = null;
      } else {
        debugPrint("❌ Offering exists but no packages available");
        errorMessage = "No subscription packages available. Verify products in App Store Connect.";
        _packages = [];
      }
      update();
    } catch (e, stackTrace) {
      debugPrint("❌ RevenueCat _loadOfferings error: $e");
      debugPrint("📚 Stack trace: $stackTrace");
      
      // More detailed error information
      if (e.toString().contains('OfferingsManager.Error error 1')) {
        errorMessage = "Products not found in App Store Connect. Check product IDs and approval status.";
      } else {
        errorMessage = "Check your network connection.";
      }
      
      _packages = [];
      update();
    }
  }

  /// Recharge les offerings (à appeler si packages sont vides)
  Future<void> reloadOfferings() async {
    debugPrint("🔄 Reloading offerings...");
    isLoading = true;
    update();
    
    try {
      // Re-configure si nécessaire
      final isConfigured = await Purchases.isConfigured;
      if (!isConfigured) {
        await Purchases.configure(
          PurchasesConfiguration(
            Platform.isIOS
                ? "appl_bpYPFTaVFyAZWuHunTTSGQRDKBT"
                : "goog_kcirOwZlnJWfyNSqObvfKxgsRtk",
          ),
        );
      }
      await _loadOfferings();
    } catch (e) {
      debugPrint("❌ Reload offerings error: $e");
      errorMessage = "Check your network connection.";
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> restorePurchases() async {
    try {
      final customerInfo = await Purchases.restorePurchases();
      isSubscribed = customerInfo.entitlements.active.isNotEmpty;
      if (isSubscribed) {
        await _resetFreeCount();
      }
      update();
    } catch (e) {
      errorMessage = "Purchase restoration failed.";
      update();
    }
  }

  Future<void> buyPackage(Package package) async {
    try {
      final purchaseResult = await Purchases.purchasePackage(package);
      final customerInfo = purchaseResult.customerInfo;

      if (customerInfo.entitlements.active.isNotEmpty) {
        isSubscribed = true;
        await _resetFreeCount(); // ✅ passe premium -> reset quota
        update();
        // Aller directement à l’app principale
        Get.offAll(() => const MainNavigation());
      }
    } on PlatformException catch (e) {
      if (e.code == '1' ||
          e.details?['readableErrorCode'] == 'PurchaseCancelledError') {
        debugPrint("Purchase cancelled by user.");
      } else {
        debugPrint("Error during purchase: $e");
        rethrow;
      }
    } catch (e) {
      debugPrint("Unexpected error during purchase: $e");
      rethrow;
    }
  }
}