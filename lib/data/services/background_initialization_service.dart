import 'package:get/get.dart';

/// Service qui gère l'initialisation en arrière-plan pendant l'affichage du splash screen
class BackgroundInitializationService extends GetxController {
  // Observables pour suivre le progrès
  final RxDouble initializationProgress = 0.0.obs;
  final RxString currentTask = ''.obs;
  final RxBool isInitialized = false.obs;
  final RxBool hasSeenOnboarding = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;

  // Liste des tâches d'initialisation
  final List<InitializationTask> _tasks = [];
  int _completedTasks = 0;

  @override
  void onInit() {
    super.onInit();
    _setupInitializationTasks();
  }

  /// Configure la liste des tâches d'initialisation
  void _setupInitializationTasks() {
    _tasks.clear();
    _tasks.addAll([
      InitializationTask(
        name: 'Initialisation du stockage',
        description: 'Configuration du système de stockage local',
        task: _initializeStorage,
      ),
      InitializationTask(
        name: 'Chargement de la localisation',
        description: 'Configuration des langues et traductions',
        task: _initializeLocalization,
      ),
      InitializationTask(
        name: 'Initialisation des contrôleurs',
        description: 'Configuration des contrôleurs de l\'application',
        task: _initializeControllers,
      ),
      InitializationTask(
        name: 'Vérification de l\'onboarding',
        description: 'Vérification du statut de première utilisation',
        task: _checkOnboardingStatus,
      ),
      InitializationTask(
        name: 'Finalisation',
        description: 'Finalisation de l\'initialisation',
        task: _finalizeInitialization,
      ),
    ]);
  }

  /// Lance l'initialisation en arrière-plan
  Future<void> startInitialization() async {
    try {
      hasError.value = false;
      errorMessage.value = '';
      _completedTasks = 0;
      initializationProgress.value = 0.0;

      for (int i = 0; i < _tasks.length; i++) {
        final task = _tasks[i];
        currentTask.value = task.description;
        try {
          await task.task();
          _completedTasks++;
          initializationProgress.value = _completedTasks / _tasks.length;
        } catch (e) {
          hasError.value = true;
          errorMessage.value = 'Erreur lors de ${task.name.toLowerCase()}';
          // Continue avec les autres tâches même en cas d'erreur
        }

        // Petite pause pour permettre à l'UI de se mettre à jour
        await Future.delayed(const Duration(milliseconds: 100));
      }

      currentTask.value = 'Initialisation terminée';
      initializationProgress.value = 1.0;
      isInitialized.value = true;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Erreur d\'initialisation générale';
      isInitialized.value = true; // Permet de continuer même en cas d'erreur
    }
  }

  /// Initialise le service de stockage
  Future<void> _initializeStorage() async {
    // Service de stockage désactivé temporairement
    // final storageService = StorageService();
    // await storageService.init();
    // Get.put(storageService);
  }

  /// Initialise le service de localisation
  Future<void> _initializeLocalization() async {
    // Service de localisation désactivé temporairement
    // if (!Get.isRegistered<LocalizationService>()) {
    //   await Get.putAsync(() => LocalizationService().init());
    // }
  }

  /// Initialise les contrôleurs
  Future<void> _initializeControllers() async {
    // Contrôleurs désactivés temporairement
    // Initialiser ResultController s'il n'est pas déjà enregistré
    // if (!Get.isRegistered<ResultController>()) {
    //   Get.put(ResultController());
    // }

    // Initialiser SettingsController
    // if (!Get.isRegistered<SettingsController>()) {
    //   Get.put(SettingsController());
    // }

    // Initialiser PurchaseProvider
    // if (!Get.isRegistered<PurchaseProvider>()) {
    //   final purchaseProvider = PurchaseProvider();
    //   Get.put(purchaseProvider);
    //   await purchaseProvider.initialize();
    // }

    // Initialiser UsageLimitService
    // if (!Get.isRegistered<UsageLimitService>()) {
    //   Get.put(UsageLimitService());
    // }
  }

  /// Vérifie le statut de l'onboarding
  Future<void> _checkOnboardingStatus() async {
    try {
      // Service d'onboarding désactivé temporairement
      // final hasSeenOnboardingValue =
      //     await OnboardingService.hasSeenOnboarding();
      // hasSeenOnboarding.value = hasSeenOnboardingValue;
      hasSeenOnboarding.value =
          true; // Par défaut, considérer que l'onboarding a été vu
    } catch (e) {
      hasSeenOnboarding.value =
          false; // Par défaut, considérer que l'onboarding n'a pas été vu
    }
  }

  /// Finalise l'initialisation
  Future<void> _finalizeInitialization() async {
    // Attendre un minimum de temps pour que l'utilisateur voie le splash screen
    await Future.delayed(const Duration(milliseconds: 500));
  }

  /// Remet à zéro le service pour une nouvelle initialisation
  void reset() {
    isInitialized.value = false;
    hasSeenOnboarding.value = false;
    hasError.value = false;
    errorMessage.value = '';
    initializationProgress.value = 0.0;
    currentTask.value = '';
    _completedTasks = 0;
  }
}

/// Classe représentant une tâche d'initialisation
class InitializationTask {
  final String name;
  final String description;
  final Future<void> Function() task;

  InitializationTask({
    required this.name,
    required this.description,
    required this.task,
  });
}
