import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/utils/logger.dart';
import '../core/services/localization_service.dart';
import 'discover_controller.dart';

class SettingsController extends GetxController {
  static const String _languageKey = 'app_language';
  static const String _darkModeKey = 'dark_mode';
  static const String _firstLaunchKey = 'is_first_launch';

  // Observable states
  final RxString currentLanguage = 'en'.obs;
  final RxBool isDarkMode = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isFirstLaunch = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  /// Charge les paramètres depuis SharedPreferences
  Future<void> loadSettings() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();

      // Charger la langue - forcer l'anglais par défaut si rien n'est sauvegardé
String? savedLanguage = prefs.getString(_languageKey);
if (savedLanguage == null || savedLanguage.isEmpty) {
  savedLanguage = 'en'; // ✅ Toujours anglais par défaut
  await prefs.setString(_languageKey, savedLanguage); // on la sauvegarde pour la suite
}
currentLanguage.value = savedLanguage;


      // Charger le mode sombre
      isDarkMode.value = prefs.getBool(_darkModeKey) ?? false;

      // Charger le statut de première ouverture
      isFirstLaunch.value = prefs.getBool(_firstLaunchKey) ?? true;
    } catch (e) {
      Logger.error('Failed to load settings', error: e);
    } finally {
      isLoading.value = false;
    }
  }

  /// Change la langue de l'application
  Future<void> changeLanguage(String languageCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);

      currentLanguage.value = languageCode;

      // Mettre à jour la locale de GetX
      Locale newLocale;
      switch (languageCode) {
        case 'fr':
          newLocale = const Locale('fr', 'FR');
          break;
        case 'en':
          newLocale = const Locale('en', 'US');
          break;
        case 'es':
          newLocale = const Locale('es', 'ES');
          break;
        default:
          newLocale = const Locale('fr', 'FR');
      }

      Get.updateLocale(newLocale);
      Logger.info('Language changed to: $languageCode');

      // Force reload of discover data
      _reloadDiscoverData();
    } catch (e) {
      Logger.error('Failed to change language', error: e);
    }
  }

  /// Active/désactive le mode sombre
  Future<void> toggleDarkMode(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_darkModeKey, value);

      isDarkMode.value = value;

      // Mettre à jour le thème de l'application
      Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Obtient le nom de la langue actuelle
  String get currentLanguageName {
    switch (currentLanguage.value) {
      case 'fr':
        return 'Français';
      case 'en':
        return 'English';
      case 'es':
        return 'Español';
      default:
        return 'Français';
    }
  }

  /// Obtient la locale actuelle
  Locale get currentLocale {
    switch (currentLanguage.value) {
      case 'fr':
        return const Locale('fr', 'FR');
      case 'en':
        return const Locale('en', 'US');
      case 'es':
        return const Locale('es', 'ES');
      default:
        return const Locale('en', 'US'); // Anglais par défaut
    }
  }

  /// Détecte la langue du système et retourne une langue supportée
  String _getSystemLanguage() {
    try {
      // Obtenir la locale du système
      final systemLocale = Get.deviceLocale ?? const Locale('en', 'US');
      final languageCode = systemLocale.languageCode.toLowerCase();

      // Vérifier si la langue est supportée
      switch (languageCode) {
        case 'fr':
          Logger.info('System language detected: French');
          return 'fr';
        case 'es':
          Logger.info('System language detected: Spanish');
          return 'es';
        case 'en':
        default:
          Logger.info(
            'System language detected: $languageCode, using English as default',
          );
          return 'en'; // Anglais par défaut si langue non supportée
      }
    } catch (e) {
      Logger.error('Error detecting system language: $e');
      return 'en'; // Anglais par défaut en cas d'erreur
    }
  }

  /// Efface les préférences de langue pour tester la détection automatique
  Future<void> clearLanguagePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_languageKey);
      Logger.info('Language preference cleared');
    } catch (e) {
      Logger.error('Error clearing language preference: $e');
    }
  }

  /// Obtient la liste des langues disponibles
  List<Map<String, String>> get availableLanguages {
    return [
      {'code': 'fr', 'name': 'Français', 'flag': '🇫🇷'},
      {'code': 'en', 'name': 'English', 'flag': '🇺🇸'},
      {'code': 'es', 'name': 'Español', 'flag': '🇪🇸'},
    ];
  }

  /// Marque que l'application n'est plus à sa première ouverture
  Future<void> markFirstLaunchComplete() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_firstLaunchKey, false);
      isFirstLaunch.value = false;
    } catch (e) {
      Logger.error('Failed to mark first launch complete', error: e);
    }
  }

  /// Simule une première ouverture (pour les tests)
  Future<void> simulateFirstLaunch() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_firstLaunchKey, true);
      isFirstLaunch.value = true;
    } catch (e) {
      Logger.error('Failed to simulate first launch', error: e);
    }
  }

  /// Réinitialise tous les paramètres
  Future<void> resetSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_languageKey);
      await prefs.remove(_darkModeKey);
      await prefs.remove(_firstLaunchKey);

      // Recharger les paramètres par défaut
      await loadSettings();
    } catch (e) {
      // Error handling without snackbar
    }
  }

  /// Ouvre les CGU
  Future<void> openTermsOfService() async {
    const url = 'https://www.qualitechapps.com/terms-of-use';
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      Logger.error('Failed to open terms of service URL', error: e);
    }
  }

  /// Ouvre la politique de confidentialité
  Future<void> openPrivacyPolicy() async {
    const url = 'https://https://qualitechapps.com/privacy-policy';
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      Logger.error('Failed to open privacy policy URL', error: e);
    }
  }

  /// Ouvre la page de contact
  Future<void> openContactUs() async {
    const url = 'https://qualitechapps.com/contact';
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      Logger.error('Failed to open contact us URL', error: e);
    }
  }

  /// Affiche les informations de l'application
  void showAppInfo() {
    Get.dialog(
      AlertDialog(
        title: const Text('À propos de Bug ID'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bug ID',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Version: 1.0.0'),
            SizedBox(height: 8),
            Text('Build: 1'),
            SizedBox(height: 16),
            Text(
              'Application d\'identification d\'insectes utilisant l\'intelligence artificielle.',
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Fermer')),
        ],
      ),
    );
  }

  /// Force le rechargement des données discover lors du changement de langue
  void _reloadDiscoverData() {
    try {
      // Clear localization cache first
      if (Get.isRegistered<LocalizationService>()) {
        final localizationService = Get.find<LocalizationService>();
        localizationService.clearCache();
        Logger.info('Localization cache cleared');
      }

      // Reload discover data
      if (Get.isRegistered<DiscoverController>()) {
        final discoverController = Get.find<DiscoverController>();
        discoverController.loadArticlesAndFacts();
        Logger.info('Discover data reloaded after language change');
      }
    } catch (e) {
      Logger.error('Failed to reload discover data', error: e);
    }
  }
}
