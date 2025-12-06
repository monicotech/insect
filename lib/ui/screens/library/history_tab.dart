import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:insect_id/controllers/library_controller.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import 'package:insect_id/core/utils/collection_helpers.dart';
import 'package:insect_id/data/models/insect_model.dart';
import 'package:insect_id/ui/screens/insect_detail_screen.dart';
import 'package:insect_id/ui/widgets/add_to_collection_sheet.dart';
import 'package:intl/intl.dart';
import 'package:hugeicons/hugeicons.dart';
import 'dart:io';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  final LibraryController _libraryController = Get.find<LibraryController>();
  final TextEditingController _searchController = TextEditingController();

  // Variables pour la multi-sélection
  bool _isSelecting = false;
  final Set<String> _selectedInsectIds = <String>{};

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _libraryController.loadHistory();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppTheme.background, AppTheme.surfaceVariant],
        ),
      ),
      child: Column(
        children: [
          // Barre d'action pour la multi-sélection
          if (_isSelecting) _buildSelectionAppBar(),
          // Search bar
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                  BoxShadow(
                    color: AppTheme.shadowWarm.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                cursorColor: AppTheme.accent,
                style: AppTheme.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w400,
                ),
                decoration: InputDecoration(
                  hintText: 'search_insect'.tr,
                  hintStyle: AppTheme.textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: Container(
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      Icons.search_rounded,
                      color: AppTheme.accent,
                      size: 22,
                    ),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? Container(
                          padding: const EdgeInsets.all(8),
                          child: IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppTheme.textSecondary.withValues(
                                  alpha: 0.1,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close_rounded,
                                color: AppTheme.textSecondary,
                                size: 16,
                              ),
                            ),
                            onPressed: () => _searchController.clear(),
                          ),
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: AppTheme.accent.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  filled: true,
                  fillColor: AppTheme.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                ),
              ),
            ),
          ),

          // Liste de l'historique
          Expanded(
            child: Obx(() {
              final currentHistory = _searchController.text.isEmpty
                  ? _libraryController.history.toList()
                  : _libraryController.searchHistory(_searchController.text);

              if (currentHistory.isEmpty) {
                return _buildEmptyState();
              }

              return RefreshIndicator(
                onRefresh: () => _libraryController.loadHistory(),
                color: AppTheme.accent,
                backgroundColor: AppTheme.surface,
                strokeWidth: 2.5,
                displacement: 60,
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  physics: const BouncingScrollPhysics(),
                  itemCount: currentHistory.length,
                  itemBuilder: (context, index) {
                    final insect = currentHistory[index];
                    return _buildHistoryItem(insect, index);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.accent.withValues(alpha: 0.15),
                    AppTheme.secondary.withValues(alpha: 0.08),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.shadowWarm.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.history_rounded,
                size: 64,
                color: AppTheme.accent.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              _searchController.text.isNotEmpty
                  ? 'no_results_found'.tr
                  : 'no_insect_identified'.tr,
              style: AppTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              _searchController.text.isNotEmpty
                  ? 'try_other_keywords'.tr
                  : 'start_identifying'.tr,
              style: AppTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(InsectModel insect, int index) {
    final isSelected = _selectedInsectIds.contains(insect.id);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: isSelected && _isSelecting
            ? Border.all(color: AppTheme.primary, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: AppTheme.shadowWarm.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => _onItemTap(insect),
          onLongPress: () => _onItemLongPress(insect),
          borderRadius: BorderRadius.circular(20),
          splashColor: AppTheme.accent.withValues(alpha: 0.08),
          highlightColor: AppTheme.accent.withValues(alpha: 0.04),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Selection indicator
                if (_isSelecting) ...[
                  _buildSelectionIndicator(isSelected),
                  const SizedBox(width: 16),
                ],

                // Large rounded thumbnail
                _buildLargeThumbnail(insect),
                const SizedBox(width: 20),

                // Content
                Expanded(child: _buildNewContent(insect)),

                // Circular delete button
                _buildCircularDeleteButton(insect),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionIndicator(bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 12),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary : Colors.transparent,
        border: Border.all(
          color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(6),
      ),
      child: isSelected
          ? const Icon(Icons.check, color: Colors.white, size: 16)
          : null,
    );
  }

  Widget _buildLargeThumbnail(InsectModel insect) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppTheme.accent.withValues(alpha: 0.1),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowMedium,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: _buildImageContent(insect),
      ),
    );
  }

  Widget _buildImageContent(InsectModel insect) {
    if (insect.imagePath.isEmpty) {
      return Container(
        color: AppTheme.primary.withValues(alpha: 0.08),
        child: Icon(
          Icons.bug_report_rounded,
          color: AppTheme.primary.withValues(alpha: 0.7),
          size: 40,
        ),
      );
    }

    return Image.file(
      File(insect.imagePath),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: AppTheme.surfaceVariant.withValues(alpha: 0.3),
          child: Icon(
            Icons.broken_image_rounded,
            color: AppTheme.textSecondary.withValues(alpha: 0.6),
            size: 40,
          ),
        );
      },
    );
  }

  Widget _buildNewContent(InsectModel insect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title - larger and bolder like in the image
        Text(
          insect.name,
          style: AppTheme.textTheme.headlineSmall?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w100,
            color: AppTheme.textPrimary,
            letterSpacing: -0.4,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),

        // Scientific name - styled like subtitle
        Text(
          insect.scientificName,
          style: AppTheme.textTheme.bodyLarge?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppTheme.textSecondary,
            letterSpacing: -0.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 16),

        // Badges row - styled like the green badges in the image
        Row(
          children: [
            _buildStyledBadge(
              _formatSimpleDate(insect.identifiedAt),
              AppTheme.accent,
            ),
            const SizedBox(width: 12),
            _buildStyledBadge(
              insect.family?.isNotEmpty == true ? insect.family! : 'Insecta',
              AppTheme.accent,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStyledBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        text,
        style: AppTheme.textTheme.labelMedium?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppTheme.surface,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  Widget _buildCircularDeleteButton(InsectModel insect) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppTheme.accent,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            _libraryController.removeFromHistory(insect.id);
          },
          borderRadius: BorderRadius.circular(22),
          splashColor: AppTheme.surface.withValues(alpha: 0.2),
          highlightColor: AppTheme.surface.withValues(alpha: 0.1),
          child: Center(
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedCancel01,
              color: AppTheme.surface,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  // Helper methods
  String _formatSimpleDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return DateFormat('HH:mm').format(date);
    } else if (difference.inDays == 1) {
      return 'Hier';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}j';
    } else {
      return DateFormat('dd MMM').format(date);
    }
  }

  // ========== MÉTHODES DE GESTION DE LA SÉLECTION ==========

  Widget _buildSelectionAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: _exitSelectionMode,
            icon: const Icon(Icons.close_rounded, color: AppTheme.surface),
          ),
          const SizedBox(width: 8),
          Text(
            '${_selectedInsectIds.length} sélectionné${_selectedInsectIds.length > 1 ? 's' : ''}',
            style: const TextStyle(
              color: AppTheme.surface,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          if (_selectedInsectIds.isNotEmpty) ...[
            IconButton(
              onPressed: _selectAll,
              icon: const Icon(
                Icons.select_all_rounded,
                color: AppTheme.surface,
              ),
              tooltip: 'Tout sélectionner',
            ),
            IconButton(
              onPressed: _addSelectedToCollection,
              icon: const Icon(Icons.folder_rounded, color: AppTheme.surface),
              tooltip: 'Ajouter à...',
            ),
          ],
        ],
      ),
    );
  }

  void _onItemTap(InsectModel insect) {
    if (_isSelecting) {
      _toggleSelection(insect.id);
    } else {
      Get.to(
        () => InsectDetailScreen(
          result: insect.toIdentificationResult(),
          imagePath: insect.imagePath,
        ),
      );
    }
  }

  void _onItemLongPress(InsectModel insect) {
    if (!_isSelecting) {
      CollectionHelpers.lightHaptic();
      setState(() {
        _isSelecting = true;
        _selectedInsectIds.add(insect.id);
      });
    }
  }

  void _toggleSelection(String insectId) {
    CollectionHelpers.selectionHaptic();
    setState(() {
      if (_selectedInsectIds.contains(insectId)) {
        _selectedInsectIds.remove(insectId);
        if (_selectedInsectIds.isEmpty) {
          _isSelecting = false;
        }
      } else {
        _selectedInsectIds.add(insectId);
      }
    });
  }

  void _exitSelectionMode() {
    setState(() {
      _isSelecting = false;
      _selectedInsectIds.clear();
    });
  }

  void _selectAll() {
    final currentHistory = _searchController.text.isEmpty
        ? _libraryController.history.toList()
        : _libraryController.searchHistory(_searchController.text);

    setState(() {
      _selectedInsectIds.addAll(currentHistory.map((i) => i.id));
    });
    CollectionHelpers.successHaptic();
  }

  void _addSelectedToCollection() {
    if (_selectedInsectIds.isEmpty) return;

    final selectedInsects = _libraryController.history
        .where((insect) => _selectedInsectIds.contains(insect.id))
        .toList();

    showAddToCollectionSheet(insects: selectedInsects).then((_) {
      // Sortir du mode sélection après l'ajout
      _exitSelectionMode();
    });
  }
}
