import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:insect_id/core/services/revenuecat_service.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/dependency_injection.dart';
import 'core/utils/logger.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/app_pages.dart';
import 'core/translations/translations.dart';
import 'controllers/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🚀 Lancer l'application avec le wrapper d'initialisation
  runApp(const AppInitializer());
}

/// Widget qui gère l'initialisation de l'application
/// Affiche un splash screen pendant le chargement
class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  bool _isInitialized = false;
  String _initialRoute = AppRoutes.onboarding;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    Logger.info('Starting application initialization');

    // 🌍 Internationalisation (ne devrait jamais échouer)
    try {
      await initializeDateFormatting('en_US', null);
      await initializeDateFormatting('fr_FR', null);
      await initializeDateFormatting('es_ES', null);
      Intl.defaultLocale = 'en_US';
    } catch (e) {
      Logger.error('Date formatting initialization failed', error: e);
    }

    // 💾 Storage (essentiel)
    GetStorage? box;
    try {
      await GetStorage.init();
      box = GetStorage();
    } catch (e) {
      Logger.error('GetStorage initialization failed', error: e);
    }

    // 🔥 Firebase (essentiel pour Remote Config)
    bool firebaseInitialized = false;
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
        Logger.info('Firebase initialized');
        firebaseInitialized = true;
      } else {
        firebaseInitialized = true;
        Logger.info('Firebase already initialized');
      }
    } catch (e) {
      Logger.error('Firebase initialization failed', error: e);
      // Si Firebase échoue, on continue mais Remote Config ne fonctionnera pas
      firebaseInitialized = false;
    }

    // 🌐 Langue
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLang = prefs.getString('app_language');
      final String effectiveLang = savedLang ?? 'en';

      final Locale appLocale = Locale(
        effectiveLang,
        effectiveLang == 'en' ? 'US' : effectiveLang.toUpperCase(),
      );
      Get.updateLocale(appLocale);
    } catch (e) {
      Logger.error('Language initialization failed', error: e);
    }

    // 💎 RevenueCat (peut échouer sans réseau)
    try {
      final purchaseProvider = Get.put(PurchaseProvider(), permanent: true);
      await purchaseProvider.initialize();
    } catch (e) {
      Logger.error('RevenueCat initialization failed', error: e);
      // S'assurer que PurchaseProvider existe quand même
      if (!Get.isRegistered<PurchaseProvider>()) {
        Get.put(PurchaseProvider(), permanent: true);
      }
    }

    // 🧩 DI (essentiel)
    try {
      await DependencyInjection.init();
      Logger.info('Dependencies initialized');
    } catch (e) {
      Logger.error('Dependency injection failed', error: e);
    }

    // 🎯 LOGIQUE ONBOARDING UNIQUE
    String route = AppRoutes.onboarding;
    try {
      final bool onboardingDone = box?.read('onboarding_done') ?? false;
      // Afficher MainNavigation (historique) en premier, pas la caméra
      route = onboardingDone ? AppRoutes.mainNavigation : AppRoutes.onboarding;
    } catch (e) {
      Logger.error('Onboarding check failed', error: e);
    }

    if (mounted) {
      setState(() {
        _initialRoute = route;
        _isInitialized = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      // 🎨 Splash screen pendant l'initialisation
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: AppTheme.background,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo de l'application
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.bug_report_rounded,
                          size: 60,
                          color: AppTheme.primary,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Indicateur de chargement
                SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // ✅ Application principale une fois initialisée
    return MyApp(initialRoute: _initialRoute);
  }
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.put(SettingsController());

    return Obx(
          () => GetMaterialApp(
        title: 'Bug Finder',
        theme: AppTheme.lightTheme,
        initialRoute: initialRoute,
        getPages: AppPages.pages,
        unknownRoute: AppPages.notFoundPage,
        debugShowCheckedModeBanner: false,

        translations: AppTranslations(),

        locale: _getLocaleFromLanguageCode(
          settingsController.currentLanguage.value.isNotEmpty
              ? settingsController.currentLanguage.value
              : 'en',
        ),
        fallbackLocale: const Locale('en', 'US'),

        supportedLocales: const [
          Locale('en', 'US'),
          Locale('fr', 'FR'),
          Locale('es', 'ES'),
        ],

        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }

  Locale _getLocaleFromLanguageCode(String languageCode) {
    switch (languageCode) {
      case 'fr':
        return const Locale('fr', 'FR');
      case 'es':
        return const Locale('es', 'ES');
      case 'en':
      default:
        return const Locale('en', 'US');
    }
  }
}
