# 📋 Guide de Migration - Clean Architecture

## 🎯 Objectif

Ce guide vous aide à migrer les écrans existants vers la nouvelle architecture Clean avec GetX.

## 🔄 Processus de migration en 6 étapes

### 1. 📊 Analyser l'écran existant

Identifiez dans l'écran actuel :
- ✅ **Logique métier** (API calls, validation, calculs)
- ✅ **Gestion d'état** (variables, setState)
- ✅ **Services externes** (caméra, permissions, stockage)
- ✅ **Navigation** (Get.to, Navigator.push)
- ✅ **Widgets complexes** (plus de 50 lignes)

### 2. 🏗️ Créer le controller

```dart
// Exemple : DiscoverController
class DiscoverController extends GetxController {
  // Services injectés
  late final DiscoverService _discoverService;
  late final NavigationService _navigationService;
  
  // États observables
  final RxList<Article> articles = <Article>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    _initializeServices();
    loadArticles();
  }
  
  // Méthodes publiques pour l'UI
  Future<void> loadArticles() async {
    try {
      isLoading.value = true;
      final result = await _discoverService.getArticles();
      articles.value = result;
    } catch (e) {
      errorMessage.value = 'Erreur de chargement';
    } finally {
      isLoading.value = false;
    }
  }
  
  void navigateToArticle(Article article) {
    _navigationService.toNamed(
      AppRoutes.articleDetail,
      arguments: {'article': article},
    );
  }
}
```

### 3. 🔧 Extraire les services

```dart
// Exemple : DiscoverService
class DiscoverService extends GetxService {
  final ApiClient _apiClient = Get.find<ApiClient>();
  
  Future<List<Article>> getArticles() async {
    try {
      final response = await _apiClient.get('/articles');
      return response.data.map((json) => Article.fromJson(json)).toList();
    } catch (e) {
      Logger.error('Error fetching articles: $e');
      throw ServiceException('Impossible de charger les articles');
    }
  }
  
  Future<Article> getArticleDetail(String id) async {
    // Logique spécialisée
  }
}
```

### 4. 🎨 Créer les widgets réutilisables

```dart
// Exemple : ArticleCard
class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;
  
  const ArticleCard({
    super.key,
    required this.article,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            // UI spécialisée pour l'article
          ],
        ),
      ),
    );
  }
}
```

### 5. 🖼️ Refactoriser l'écran

```dart
// Exemple : DiscoverScreenRefactored
class DiscoverScreenRefactored extends StatelessWidget {
  const DiscoverScreenRefactored({super.key});
  
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverController>(
      init: DiscoverController(),
      builder: (controller) {
        return Scaffold(
          appBar: _buildAppBar(),
          body: Obx(() {
            if (controller.isLoading.value) {
              return const LoadingWidget();
            }
            
            if (controller.errorMessage.value.isNotEmpty) {
              return ErrorWidget(
                message: controller.errorMessage.value,
                onRetry: controller.loadArticles,
              );
            }
            
            return _buildArticlesList(controller);
          }),
        );
      },
    );
  }
  
  Widget _buildArticlesList(DiscoverController controller) {
    return ListView.builder(
      itemCount: controller.articles.length,
      itemBuilder: (context, index) {
        final article = controller.articles[index];
        return ArticleCard(
          article: article,
          onTap: () => controller.navigateToArticle(article),
        );
      },
    );
  }
}
```

### 6. 🔗 Mettre à jour les dépendances

```dart
// Dans dependency_injection.dart
static Future<void> _initServices() async {
  // Ajouter le nouveau service
  Get.put<DiscoverService>(DiscoverService());
}

static Future<void> _initControllers() async {
  // Ajouter le nouveau controller
  Get.put<DiscoverController>(DiscoverController());
}
```

## 📝 Checklist de migration

### ✅ Avant de commencer
- [ ] Analyser l'écran existant
- [ ] Identifier les responsabilités
- [ ] Lister les dépendances externes
- [ ] Planifier la structure des widgets

### ✅ Pendant la migration
- [ ] Créer le controller avec les états observables
- [ ] Extraire les services spécialisés
- [ ] Créer les widgets réutilisables
- [ ] Refactoriser l'écran pour ne garder que l'UI
- [ ] Mettre à jour le dependency injection
- [ ] Ajouter la route dans app_routes.dart

### ✅ Après la migration
- [ ] Tester toutes les fonctionnalités
- [ ] Vérifier les performances
- [ ] Écrire des tests unitaires
- [ ] Documenter les changements
- [ ] Code review

## 🚨 Pièges à éviter

### ❌ Ne pas faire
```dart
// Logique métier dans l'UI
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiService.getData(), // ❌ Appel direct dans l'UI
      builder: (context, snapshot) {
        // ❌ Logique complexe dans le builder
        if (snapshot.hasData) {
          final processedData = snapshot.data
              .where((item) => item.isValid)
              .map((item) => item.transform())
              .toList();
          return ListView.builder(...);
        }
      },
    );
  }
}
```

### ✅ Faire
```dart
// Logique dans le controller
class MyController extends GetxController {
  final RxList<ProcessedItem> items = <ProcessedItem>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    loadData();
  }
  
  Future<void> loadData() async {
    final rawData = await _apiService.getData();
    final processedData = rawData
        .where((item) => item.isValid)
        .map((item) => item.transform())
        .toList();
    items.value = processedData;
  }
}

// UI simple et réactive
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyController>(
      builder: (controller) {
        return Obx(() => ListView.builder(
          itemCount: controller.items.length,
          itemBuilder: (context, index) => ItemWidget(
            item: controller.items[index],
          ),
        ));
      },
    );
  }
}
```

## 🎯 Exemples d'écrans à migrer

### 1. **SettingsScreen**
- **Services à extraire** : PreferencesService, ThemeService
- **Widgets à créer** : SettingTile, ToggleSettingTile
- **Controller** : SettingsController

### 2. **LibraryScreen**
- **Services à extraire** : LibraryService, StorageService
- **Widgets à créer** : CollectionCard, InsectCard
- **Controller** : LibraryController

### 3. **DiscoverScreen**
- **Services à extraire** : DiscoverService, ContentService
- **Widgets à créire** : ArticleCard, FactCard
- **Controller** : DiscoverController

## 📚 Ressources utiles

- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Clean Architecture Guide](../ARCHITECTURE_CLEAN.md)
- [Comparison Before/After](../REFACTORING_COMPARISON.md)

## 🆘 Support

Si vous rencontrez des difficultés :
1. Consultez les exemples dans `HomeScreenRefactored`
2. Vérifiez la structure des services existants
3. Suivez les patterns établis dans l'architecture
