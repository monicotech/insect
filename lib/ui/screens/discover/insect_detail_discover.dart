import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import 'package:insect_id/data/models/discover_insect.dart';

class InsectDetailDiscover extends StatelessWidget {
  final DiscoverInsect insect;

  const InsectDetailDiscover({super.key, required this.insect});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        bottom: true,
        child: CustomScrollView(
          slivers: [
            // Clean hero section
            SliverAppBar(
              expandedHeight: 340,
              pinned: true,
              elevation: 0,
              backgroundColor: AppTheme.surface,
              surfaceTintColor: Colors.transparent,
              leading: _buildMinimalistButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onPressed: () => Get.back(),
              ),
              actions: const [],
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  color: AppTheme.background,
                  child: Stack(
                    children: [
                      // Subtle pattern background
                      Positioned.fill(
                        child: CustomPaint(
                          painter: MinimalistNaturePatternPainter(),
                        ),
                      ),

                      // Main insect display
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 40),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Clean insect icon container
                              Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: AppTheme.primary.withValues(
                                    alpha: 0.08,
                                  ),
                                  borderRadius: BorderRadius.circular(60),
                                  border: Border.all(
                                    color: AppTheme.primary.withValues(
                                      alpha: 0.2,
                                    ),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.shadowMedium.withOpacity(
                                        0.08,
                                      ),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.pest_control_rodent_rounded,
                                  size: 60,
                                  color: AppTheme.primary,
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Clean title section
                              Column(
                                children: [
                                  Text(
                                    insect.name,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.textPrimary,
                                      letterSpacing: -0.5,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.surfaceContainer,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text(
                                      insect.scientificName,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontStyle: FontStyle.italic,
                                        color: AppTheme.textSecondary,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Clean status badges
                      Positioned(
                        top: 100,
                        right: 20,
                        child: Column(
                          children: [
                            _buildCleanRarityBadge(insect.rarity),
                            if (insect.isDangerous) ...[
                              const SizedBox(height: 8),
                              _buildCleanWarningBadge(),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Clean content section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    // Clean stats grid
                    _buildCleanStatsGrid(),
                    const SizedBox(height: 24),

                    // Overview card
                    _buildCleanCard(
                      title: 'overview'.tr,
                      icon: Icons.eco_outlined,
                      iconColor: AppTheme.primary,
                      child: Text(
                        insect.summary,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppTheme.textSecondary,
                          height: 1.6,
                          letterSpacing: 0.1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Description card
                    _buildCleanCard(
                      title: 'description'.tr,
                      icon: Icons.description_outlined,
                      iconColor: AppTheme.secondary,
                      child: Text(
                        insect.description,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppTheme.textSecondary,
                          height: 1.6,
                          letterSpacing: 0.1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Characteristics card
                    if (insect.characteristics.isNotEmpty)
                      _buildCharacteristicsCleanCard(),

                    const SizedBox(height: 32),

                    // Clean action buttons
                    _buildCleanActionButtons(context),

                    const SizedBox(height: 40),

                    // Additional spacing to ensure content is not hidden by bottom navigation
                    SizedBox(
                      height:
                          MediaQuery.of(context).viewPadding.bottom +
                          kBottomNavigationBarHeight +
                          16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalistButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.outline, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowMedium.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, size: 20),
        color: AppTheme.textPrimary,
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildCleanStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildCleanStatCard(
            Icons.straighten_rounded,
            'size'.tr,
            insect.size,
            AppTheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildCleanStatCard(
            Icons.forest_outlined,
            'habitat'.tr,
            insect.habitat,
            AppTheme.secondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildCleanStatCard(
            Icons.restaurant_menu_rounded,
            'diet'.tr,
            insect.diet,
            AppTheme.tertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildCleanStatCard(
    IconData icon,
    String label,
    String value,
    Color themeColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outline, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowMedium.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: themeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: themeColor, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textHint,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildCleanCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.outline, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowMedium.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildCharacteristicsCleanCard() {
    return _buildCleanCard(
      title: 'key_features'.tr,
      icon: Icons.auto_awesome_outlined,
      iconColor: AppTheme.tertiary,
      child: Column(
        children: insect.characteristics.asMap().entries.map((entry) {
          final index = entry.key;
          final characteristic = entry.value;

          return Container(
            margin: EdgeInsets.only(
              bottom: index == insect.characteristics.length - 1 ? 0 : 12,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    characteristic,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCleanActionButtons(BuildContext context) {
    return const SizedBox.shrink();
  }

  Widget _buildCleanRarityBadge(String rarity) {
    Color color;
    Color bgColor;
    String label;
    IconData icon;

    switch (rarity) {
      case 'common':
        color = AppTheme.success;
        bgColor = AppTheme.success.withValues(alpha: 0.1);
        label = 'common'.tr;
        icon = Icons.circle;
        break;
      case 'uncommon':
        color = AppTheme.secondary;
        bgColor = AppTheme.secondary.withOpacity(0.1);
        label = 'uncommon'.tr;
        icon = Icons.star_outline;
        break;
      case 'rare':
        color = AppTheme.warning;
        bgColor = AppTheme.warning.withValues(alpha: 0.1);
        label = 'rare'.tr;
        icon = Icons.diamond_outlined;
        break;
      default:
        color = AppTheme.textTertiary;
        bgColor = AppTheme.surfaceVariant;
        label = 'unknown'.tr;
        icon = Icons.help_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCleanWarningBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.warning.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning_amber_rounded, color: AppTheme.warning, size: 14),
          const SizedBox(width: 4),
          Text(
            'caution'.tr,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.warning,
            ),
          ),
        ],
      ),
    );
  }
}

// Minimalist custom painter
class MinimalistNaturePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Subtle leaf elements
    paint.color = AppTheme.success.withValues(alpha: 0.03);

    for (int i = 0; i < 2; i++) {
      final path = Path();
      final centerX = size.width * 0.85 + i * 25;
      final centerY = size.height * 0.15 + i * 20;

      path.moveTo(centerX, centerY - 12);
      path.quadraticBezierTo(
        centerX + 12,
        centerY - 4,
        centerX + 8,
        centerY + 8,
      );
      path.quadraticBezierTo(centerX, centerY + 12, centerX - 8, centerY + 8);
      path.quadraticBezierTo(centerX - 12, centerY - 4, centerX, centerY - 12);
      canvas.drawPath(path, paint);
    }

    // Subtle circles
    paint.color = AppTheme.secondary.withValues(alpha: 0.02);
    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(size.width * 0.1 + i * 25, size.height * 0.8 + (i % 2) * 15),
        (6 + i) as double,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
