# Architecture Clean - Insect ID

## 🏗️ Vue d'ensemble

Cette application Flutter suit les principes de **Clean Architecture** avec **GetX** pour la gestion d'état et la navigation. L'architecture sépare clairement les responsabilités et facilite la maintenance, les tests et l'évolutivité.

## 📁 Structure des dossiers

```
lib/
├── core/                          # Fonctionnalités transversales
│   ├── constants/                 # Constantes de l'application
│   ├── routes/                    # Système de routing centralisé
│   ├── services/                  # Services core (navigation, etc.)
│   ├── theme/                     # Thème et styles
│   └── utils/                     # Utilitaires (DI, logger, etc.)
├── data/                          # Couche de données
│   ├── models/                    # Modèles de données
│   ├── repositories/              # Implémentations des repositories
│   └── services/                  # Services de données (API, local, etc.)
├── controllers/                   # Contrôleurs GetX (logique métier)
├── ui/                           # Interface utilisateur
│   ├── screens/                   # Écrans de l'application
│   └── widgets/                   # Widgets réutilisables
└── main.dart                     # Point d'entrée
```

## 🎯 Principes appliqués

### 1. Séparation des responsabilités
- **UI (Screens/Widgets)** : Affichage uniquement
- **Controllers** : Logique métier et gestion d'état
- **Services** : Fonctionnalités spécialisées (caméra, permissions, etc.)
- **Repositories** : Accès aux données

### 2. Injection de dépendances
- Utilisation de GetX pour l'injection de dépendances
- Services initialisés au démarrage dans `DependencyInjection`
- Accès via `Get.find<ServiceType>()`

### 3. Gestion d'état réactive
- États observables avec `RxBool`, `RxString`, etc.
- Interface réactive avec `Obx()` et `GetBuilder()`
- Séparation claire entre état UI et logique métier

## 🔧 Services principaux

### CameraService
```dart
// Responsabilité : Gestion complète de la caméra
final cameraService = Get.find<CameraService>();
await cameraService.initializeCamera();
final imagePath = await cameraService.takePicture();
```

### PermissionService
```dart
// Responsabilité : Gestion des permissions
final permissionService = Get.find<PermissionService>();
final hasPermission = await permissionService.requestCameraPermission();
```

### NavigationService
```dart
// Responsabilité : Navigation centralisée avec validation
final navigationService = Get.find<NavigationService>();
await navigationService.toNamed(AppRoutes.home);
```

### ImagePickerService
```dart
// Responsabilité : Sélection d'images
final imagePickerService = Get.find<ImagePickerService>();
final imagePath = await imagePickerService.pickImageFromGallery();
```

## 🎮 Controllers

### HomeController
```dart
class HomeController extends GetxController {
  // Services injectés
  late final CameraService _cameraService;
  late final PermissionService _permissionService;
  
  // États observables pour l'UI
  final RxBool isProcessing = false.obs;
  final RxString errorMessage = ''.obs;
  
  // Méthodes publiques pour l'UI
  Future<String?> takePicture() async { ... }
  Future<bool> identifyInsect(String imagePath) async { ... }
}
```

## 🖼️ Widgets réutilisables

### CameraPreviewWidget
```dart
// Widget spécialisé pour l'aperçu caméra
CameraPreviewWidget(
  controller: cameraController,
  isInitialized: isInitialized,
)
```

### CameraControlsWidget
```dart
// Widget pour les contrôles de caméra
CameraControlsWidget(
  onTakePicture: _handleTakePicture,
  onPickFromGallery: _handlePickFromGallery,
  onShowTips: _handleShowTips,
)
```

## 🛣️ Système de routing

### Définition des routes
```dart
// core/routes/app_routes.dart
class AppRoutes {
  static const String home = '/home';
  static const String camera = '/camera';
  static const String settings = '/settings';
}
```

### Configuration des pages
```dart
// core/routes/app_pages.dart
static final List<GetPage> pages = [
  GetPage(
    name: AppRoutes.home,
    page: () => const HomeScreenRefactored(),
    transition: Transition.fadeIn,
  ),
];
```

## 📱 Exemple d'écran refactorisé

### Avant (HomeScreen original - 924 lignes)
```dart
class _HomeScreenState extends State<HomeScreen> {
  CameraController? _cameraController;
  bool _isCameraInitialized = false;
  // ... 900+ lignes de logique mélangée avec UI
}
```

### Après (HomeScreenRefactored - ~250 lignes)
```dart
class _HomeScreenRefactoredState extends State<HomeScreenRefactored> {
  late final HomeController _controller;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMainContent(),
          _buildProcessingOverlay(),
          _buildControls(),
        ],
      ),
    );
  }
  
  // Méthodes de gestion d'événements simples
  Future<void> _handleTakePicture() async {
    final imagePath = await _controller.takePicture();
    if (imagePath != null) {
      await _showPhotoPreview(imagePath);
    }
  }
}
```

## ✅ Avantages de cette architecture

1. **Maintenabilité** : Code organisé et responsabilités claires
2. **Testabilité** : Services et controllers facilement testables
3. **Réutilisabilité** : Widgets et services réutilisables
4. **Évolutivité** : Ajout de nouvelles fonctionnalités facilité
5. **Lisibilité** : Code plus court et plus clair
6. **Performance** : Gestion d'état optimisée avec GetX

## 🔄 Migration des autres écrans

Pour migrer un écran existant :

1. **Extraire la logique** vers un controller dédié
2. **Créer des services** pour les fonctionnalités spécialisées
3. **Séparer les widgets** complexes en composants réutilisables
4. **Utiliser le NavigationService** pour la navigation
5. **Nettoyer l'UI** pour ne garder que l'affichage

## 🧪 Tests

```dart
// Exemple de test d'un service
void main() {
  group('CameraService', () {
    late CameraService cameraService;
    
    setUp(() {
      cameraService = CameraService();
    });
    
    test('should initialize camera successfully', () async {
      final result = await cameraService.initializeCamera();
      expect(result, isTrue);
    });
  });
}
```

## 📚 Ressources

- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Flutter Architecture Samples](https://github.com/brianegan/flutter_architecture_samples)
