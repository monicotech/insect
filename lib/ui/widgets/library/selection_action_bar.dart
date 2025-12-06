import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_theme.dart';

/// Widget pour la barre d'actions lors de la sélection multiple
class SelectionActionBar extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onSelectAll;
  final VoidCallback onAddToCollection;
  final VoidCallback onCancel;

  const SelectionActionBar({
    super.key,
    required this.selectedCount,
    required this.onSelectAll,
    required this.onAddToCollection,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Bouton annuler
            _buildActionButton(
              icon: Icons.close_rounded,
              onTap: onCancel,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              iconColor: Colors.white,
            ),

            const SizedBox(width: 16),

            // Compteur de sélection
            Expanded(
              child: Text(
                '$selectedCount ${'item'.tr}${selectedCount > 1 ? 's' : ''} ${'selected'.tr}${selectedCount > 1 ? 's' : ''}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Bouton tout sélectionner
            _buildActionButton(
              icon: Icons.select_all_rounded,
              onTap: () {
                HapticFeedback.selectionClick();
                onSelectAll();
              },
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              iconColor: Colors.white,
            ),

            const SizedBox(width: 12),

            // Bouton ajouter à la collection
            _buildActionButton(
              icon: Icons.add_rounded,
              onTap: () {
                HapticFeedback.lightImpact();
                onAddToCollection();
              },
              backgroundColor: Colors.white,
              iconColor: AppTheme.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color backgroundColor,
    required Color iconColor,
  }) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Icon(icon, color: iconColor, size: 22),
        ),
      ),
    );
  }
}

/// Widget pour la barre d'actions avec animation
class AnimatedSelectionActionBar extends StatefulWidget {
  final int selectedCount;
  final VoidCallback onSelectAll;
  final VoidCallback onAddToCollection;
  final VoidCallback onCancel;

  const AnimatedSelectionActionBar({
    super.key,
    required this.selectedCount,
    required this.onSelectAll,
    required this.onAddToCollection,
    required this.onCancel,
  });

  @override
  State<AnimatedSelectionActionBar> createState() =>
      _AnimatedSelectionActionBarState();
}

class _AnimatedSelectionActionBarState extends State<AnimatedSelectionActionBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: SelectionActionBar(
        selectedCount: widget.selectedCount,
        onSelectAll: widget.onSelectAll,
        onAddToCollection: widget.onAddToCollection,
        onCancel: widget.onCancel,
      ),
    );
  }
}
