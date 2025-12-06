import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/library_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/collection_helpers.dart';
import '../../data/models/insect_model.dart';
import '../../data/models/collection_model.dart';

/// Bottom sheet pour ajouter des insectes à des collections
class AddToCollectionSheet extends StatefulWidget {
  final List<InsectModel> insects;

  const AddToCollectionSheet({super.key, required this.insects});

  @override
  State<AddToCollectionSheet> createState() => _AddToCollectionSheetState();
}

class _AddToCollectionSheetState extends State<AddToCollectionSheet>
    with TickerProviderStateMixin {
  final LibraryController _libraryController = Get.find<LibraryController>();
  final TextEditingController _searchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: 300);

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<CollectionModel> _filteredCollections = [];
  List<CollectionModel> _suggestions = [];
  bool _isLoading = false;
  bool _isCreating = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _loadCollections();
    _loadSuggestions();
    _searchController.addListener(_onSearchChanged);
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: CollectionAnimations.mediumDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
  }

  void _loadCollections() {
    setState(() {
      _filteredCollections = _libraryController.collections.toList();
    });
  }

  void _loadSuggestions() {
    setState(() {
      _suggestions = [];
    });
  }

  void _onSearchChanged() {
    _debouncer.run(() {
      _performSearch(_searchController.text);
    });
  }

  Future<void> _performSearch(String query) async {
    setState(() => _isLoading = true);

    try {
      final results = await _libraryController.searchCollections(query);
      setState(() {
        _filteredCollections = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_buildHeader(), _buildSearchField(), _buildContent()],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.folder_rounded,
              color: AppTheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  CollectionMessages.addTo,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.insects.length == 1
                      ? widget.insects.first.name
                      : '${widget.insects.length} insectes sélectionnés',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(
              Icons.close_rounded,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outline.withValues(alpha: 0.2)),
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: CollectionMessages.search,
          hintStyle: TextStyle(
            color: AppTheme.textSecondary.withValues(alpha: 0.7),
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppTheme.textSecondary.withValues(alpha: 0.7),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16),
      ),
    );
  }

  Widget _buildContent() {
    return Flexible(
      child: Container(
        constraints: const BoxConstraints(maxHeight: 400),
        child: Column(
          children: [
            if (_suggestions.isNotEmpty) _buildSuggestions(),
            Expanded(child: _buildCollectionsList()),
            _buildCreateButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestions() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 20, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            CollectionMessages.suggestions,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _suggestions.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final collection = _suggestions[index];
                return _buildSuggestionChip(collection);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(CollectionModel collection) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _addToCollection(collection),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: 16,
                color: AppTheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                collection.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${collection.insectCount}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollectionsList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
        ),
      );
    }

    if (_filteredCollections.isEmpty) {
      return _buildEmptyState();
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          itemCount: _filteredCollections.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final collection = _filteredCollections[index];
            return _buildCollectionTile(collection);
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.folder_off_rounded,
              size: 48,
              color: AppTheme.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              _searchController.text.isEmpty
                  ? CollectionMessages.noCollections
                  : CollectionMessages.noCollectionsFound,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchController.text.isEmpty
                  ? CollectionMessages.createFirstCollection
                  : CollectionMessages.searchOrCreate,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionTile(CollectionModel collection) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _addToCollection(collection),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.outline.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.folder_rounded,
                  color: AppTheme.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      collection.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    if (collection.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        collection.description.truncate(50),
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.textSecondary.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      CollectionHelpers.formatCount(collection.insectCount),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: AppTheme.primary,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreateButton() {
    final query = _searchController.text.trim();
    final showCreateWithName =
        query.isNotEmpty &&
        !_filteredCollections.any(
          (c) => c.name.toLowerCase() == query.toLowerCase(),
        );

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          if (showCreateWithName)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isCreating
                      ? null
                      : () => _createCollectionWithName(query),
                  icon: _isCreating
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.surface,
                            ),
                          ),
                        )
                      : const Icon(Icons.add_rounded, size: 20),
                  label: Text(
                    CollectionMessages.createCollectionWithName(query),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondary,
                    foregroundColor: AppTheme.surface,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _showCreateCollectionDialog,
              icon: const Icon(Icons.create_new_folder_rounded, size: 20),
              label: const Text(
                CollectionMessages.newCollection,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primary,
                side: BorderSide(
                  color: AppTheme.primary.withValues(alpha: 0.3),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========== LOGIQUE MÉTIER ==========

  Future<void> _addToCollection(CollectionModel collection) async {
    CollectionHelpers.lightHaptic();

    try {
      final insectIds = widget.insects.map((i) => i.id).toList();

      if (insectIds.length == 1) {
        await _libraryController.addInsectToCollectionSilent(
          collection.id,
          insectIds.first,
        );

        CollectionHelpers.successHaptic();
        Get.back();

        Get.snackbar(
          CollectionMessages.success,
          CollectionMessages.singleInsectAdded(collection.name),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppTheme.primary,
          colorText: AppTheme.surface,
          duration: CollectionAnimations.snackbarDuration,
        );
      } else {
        await _libraryController.addInsectsToCollection(
          collection.id,
          insectIds,
        );

        CollectionHelpers.successHaptic();
        Get.back();

        Get.snackbar(
          CollectionMessages.success,
          CollectionMessages.multipleInsectsAdded(
            insectIds.length,
            collection.name,
          ),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppTheme.primary,
          colorText: AppTheme.surface,
          duration: CollectionAnimations.snackbarDuration,
        );
      }
    } catch (e) {
      CollectionHelpers.errorHaptic();
      Get.snackbar(
        CollectionMessages.error,
        '${CollectionMessages.cannotAdd}, ${CollectionMessages.tryAgain}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppTheme.error,
        colorText: AppTheme.surface,
        duration: CollectionAnimations.snackbarDuration,
      );
    }
  }

  Future<void> _createCollectionWithName(String name) async {
    if (_isCreating) return;

    setState(() => _isCreating = true);
    CollectionHelpers.lightHaptic();

    try {
      final collection = await _libraryController.createCollectionSilent(
        name: name,
      );

      // Ajouter les insectes à la nouvelle collection
      await _addToCollection(collection);
    } catch (e) {
      setState(() => _isCreating = false);
      CollectionHelpers.errorHaptic();
      Get.snackbar(
        CollectionMessages.error,
        '${CollectionMessages.cannotAdd}, ${CollectionMessages.tryAgain}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppTheme.error,
        colorText: AppTheme.surface,
        duration: CollectionAnimations.snackbarDuration,
      );
    }
  }

  void _showCreateCollectionDialog() {
    CollectionHelpers.selectionHaptic();

    final nameController = TextEditingController();
    final descriptionController = TextEditingController();

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          CollectionMessages.newCollection,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nom de la collection',
                hintText: 'Ex: Mes papillons',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (optionnel)',
                hintText: 'Décrivez votre collection...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(CollectionMessages.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (nameController.text.trim().isNotEmpty) {
                Get.back();
                await _createCollectionWithName(nameController.text.trim());
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: AppTheme.surface,
            ),
            child: const Text(CollectionMessages.create),
          ),
        ],
      ),
    );
  }
}

/// Fonction utilitaire pour afficher le sheet
Future<void> showAddToCollectionSheet({
  required List<InsectModel> insects,
}) async {
  return Get.bottomSheet(
    AddToCollectionSheet(insects: insects),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    enterBottomSheetDuration: CollectionAnimations.mediumDuration,
    exitBottomSheetDuration: CollectionAnimations.shortDuration,
  );
}
