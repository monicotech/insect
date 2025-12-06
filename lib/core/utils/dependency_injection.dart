import 'package:get/get.dart';
// Services
import '../../data/services/firebase_remote_config_service.dart';
import '../../data/services/gpt_service.dart';
import '../../data/services/library_service.dart';
import '../../data/services/insect_service.dart';
import '../../data/services/discover_ai_service.dart';
import '../../data/services/static_insect_service.dart';
import '../../data/services/camera_service.dart';
import '../../data/services/permission_service.dart';
import '../../data/services/image_picker_service.dart';
import '../services/navigation_service.dart';
import '../services/localization_service.dart';
// Repositories
import '../../data/repositories/identification_repository.dart';
import '../../data/repositories/identification_repository_impl.dart';
import '../../data/repositories/insect_repository.dart';
import '../../data/repositories/insect_repository_impl.dart';
import '../../data/repositories/discover_repository.dart';
import '../../data/repositories/discover_repository_impl.dart';
// Controllers
import '../../controllers/insect_identification_controller.dart';
import '../../controllers/discover_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../controllers/library_controller.dart';
import '../../controllers/history_controller.dart';
import '../../controllers/config_debug_controller.dart';

/// Dependency injection setup for the application
class DependencyInjection {
  /// Initialize all dependencies
  static Future<void> init() async {
    // Initialize services first
    await _initServices();

    // Initialize repositories
    await _initRepositories();

    // Initialize controllers
    await _initControllers();
  }

  /// Initialize core services
  static Future<void> _initServices() async {
    // Core navigation service (must be first)
    Get.put<NavigationService>(NavigationService());

    // Core device services (must be initialized first)
    Get.put<PermissionService>(PermissionService());
    Get.put<CameraService>(CameraService());
    Get.put<ImagePickerService>(ImagePickerService());

    // Firebase and API services
    // Initialiser Remote Config et attendre qu'il soit chargé
    final remoteConfigService = FirebaseRemoteConfigService();
    Get.put<FirebaseRemoteConfigService>(remoteConfigService);
    // Déclencher l'initialisation explicitement et attendre qu'elle soit terminée
    // (onInit() peut être appelé de manière asynchrone par GetX)
    await remoteConfigService.ensureLoaded(timeout: const Duration(seconds: 10));
    
    Get.put<GPTService>(GPTService());

    // Data services - Initialiser LibraryService avec le nouveau système persistant
    final libraryService = LibraryService();
    await libraryService.init();
    Get.put<LibraryService>(libraryService);

    Get.put<InsectService>(InsectService());
    Get.put<DiscoverAIService>(DiscoverAIService());
    Get.put<StaticInsectService>(StaticInsectService());

    // Localization service for discover data
    Get.put<LocalizationService>(LocalizationService());
  }

  /// Initialize repositories
  static Future<void> _initRepositories() async {
    // Get required services
    final gptService = Get.find<GPTService>();
    final configService = Get.find<FirebaseRemoteConfigService>();
    final libraryService = Get.find<LibraryService>();

    final discoverService = Get.find<DiscoverAIService>();

    // Initialize repositories
    Get.put<IdentificationRepository>(
      IdentificationRepositoryImpl(
        gptService: gptService,
        configService: configService,
      ),
    );

    Get.put<InsectRepository>(
      InsectRepositoryImpl(libraryService: libraryService),
    );

    Get.put<DiscoverRepository>(
      DiscoverRepositoryImpl(discoverService: discoverService),
    );
  }

  /// Initialize controllers
  static Future<void> _initControllers() async {
    // Core controllers
    Get.put<InsectIdentificationController>(InsectIdentificationController());
    Get.put<LibraryController>(LibraryController());
    Get.put<HistoryController>(HistoryController());
    Get.put<DiscoverController>(DiscoverController());
    Get.put<SettingsController>(SettingsController());

    // Debug controllers (lazy loading)
    Get.lazyPut<ConfigDebugController>(() => ConfigDebugController());
  }

  /// Clean up all dependencies
  static void dispose() {
    Get.reset();
  }
}
