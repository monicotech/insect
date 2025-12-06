import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import '../../ui/screens/onboarding_screen.dart';
import '../../ui/screens/home/home_screen_refactored.dart';
import '../../ui/screens/main_navigation.dart';
import '../../ui/screens/photo_preview_screen.dart';
import '../../ui/screens/insect_detail_screen.dart';
import '../../ui/screens/no_insect_detected_screen.dart';
import '../../ui/screens/discover/discover_screen.dart';
import '../../ui/screens/discover/article_detail_screen.dart';
import '../../ui/screens/discover/insect_detail_discover.dart';
import '../../ui/screens/library/library_screen.dart';
import '../../ui/screens/simple_settings_screen.dart';
import '../../ui/screens/language_selection_screen.dart';
import '../../ui/screens/paywall_screen.dart';

/// Configuration centralisée des pages GetX
/// Responsabilité : Mapping entre routes et pages
class AppPages {
  /// Liste de toutes les pages de l'application
  static final List<GetPage> pages = [
    // Onboarding
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Écran d'accueil refactorisé
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreenRefactored(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Navigation principale
    GetPage(
      name: AppRoutes.mainNavigation,
      page: () => const MainNavigation(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Aperçu photo
    GetPage(
      name: AppRoutes.photoPreview,
      page: () => PhotoPreviewScreen(
        imagePath: Get.arguments['imagePath'] ?? '',
        onRetake: Get.arguments['onRetake'] ?? () {},
        onConfirm: Get.arguments['onConfirm'] ?? () {},
      ),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Résultat d'identification
    GetPage(
      name: AppRoutes.identificationResult,
      page: () => InsectDetailScreen(
        result: Get.arguments['result'],
        imagePath: Get.arguments['imagePath'],
      ),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Aucun insecte détecté
    GetPage(
      name: AppRoutes.noInsectDetected,
      page: () => NoInsectDetectedScreen(
        imagePath: Get.arguments['imagePath'] ?? '',
        message: Get.arguments['message'] ?? 'Aucun insecte détecté',
      ),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Découverte
    GetPage(
      name: AppRoutes.discover,
      page: () => const DiscoverScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Détail article
    GetPage(
      name: AppRoutes.articleDetail,
      page: () => ArticleDetailScreen(article: Get.arguments['article']),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Détail insecte découverte
    GetPage(
      name: AppRoutes.insectDetail,
      page: () => InsectDetailDiscover(insect: Get.arguments['insect']),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),


    // Paramètres
    GetPage(
      name: AppRoutes.settings,
      page: () => const SimpleSettingsScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Paramètres simples
    GetPage(
      name: AppRoutes.simpleSettings,
      page: () => const SimpleSettingsScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // Sélection de langue
    GetPage(
      name: AppRoutes.languageSelection,
      page: () => const LanguageSelectionScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),


   
  ];

  /// Page par défaut (404)
  static GetPage get notFoundPage => GetPage(
    name: AppRoutes.notFound,
    page: () => const Scaffold(body: Center(child: Text('Page non trouvée'))),
  );

  /// Obtient une page par son nom
  static GetPage? getPageByName(String name) {
    try {
      return pages.firstWhere((page) => page.name == name);
    } catch (e) {
      return null;
    }
  }

  /// Vérifie si une page existe
  static bool pageExists(String name) {
    return getPageByName(name) != null;
  }
}
