import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:insect_id/controllers/library_controller.dart';
import 'package:insect_id/core/services/revenuecat_service.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import 'home/home_screen_refactored.dart';
import 'library/library_screen.dart';
import 'settings_screen.dart';
import 'paywall_screen.dart';

class MainNavigation extends StatefulWidget {
  final int initialIndex;
  const MainNavigation({super.key, this.initialIndex = 0});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> with TickerProviderStateMixin {
  late int _currentIndex;
  late AnimationController _fabAnimationController;
  late Animation<double> _fabAnimation;

  final List<Widget> _screens = const [
    LibraryScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;

    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

    _fabAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabAnimationController, curve: Curves.easeInOut),
    );

    // ✅ Ouvrir le paywall au lancement si l’utilisateur n’a pas l’accès Pro (fermeture possible)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final pp = Get.find<PurchaseProvider>();
        if (pp.shouldShowPaywall) {
        }
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _fabAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: _screens[_currentIndex],

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: AnimatedBuilder(
        animation: _fabAnimation,
        builder: (context, child) {
          return Container(
            margin: const EdgeInsets.only(top: 8),
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.primary, AppTheme.primary.withValues(alpha: 0.9)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: 0.3 + (_fabAnimation.value * 0.2)),
                  blurRadius: 16 + (_fabAnimation.value * 8),
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(40),
                onTap: () => Get.to(() => const HomeScreenRefactored()),
                child: Transform.scale(
                  scale: 1.0 + (_fabAnimation.value * 0.1),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedCamera01,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: Container(
        height: 88,
        decoration: BoxDecoration(
          color: AppTheme.surface.withValues(alpha: 0.98),
          border: Border.all(color: AppTheme.border.withValues(alpha: 0.3), width: 0.5),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 8)),
            BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 4, offset: const Offset(0, 2)),
          ],
        ),
        child: BottomAppBar(
          height: 88,
          color: Colors.transparent,
          elevation: 0,
          shape: const CustomNotchedShape(),
          notchMargin: 12,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: _NavItem(
                  icon: HugeIcons.strokeRoundedBookOpen01,
                  selectedIcon: HugeIcons.strokeRoundedBookOpen01,
                  selected: _currentIndex == 0,
                  onTap: () {
                    setState(() => _currentIndex = 0);
                    try {
                      final libraryController = Get.find<LibraryController>();
                      libraryController.loadHistory();
                    } catch (_) {}
                  },
                ),
              ),
              const SizedBox(width: 80),
              Expanded(
                child: _NavItem(
                  icon: HugeIcons.strokeRoundedSettings02,
                  selectedIcon: HugeIcons.strokeRoundedSettings02,
                  selected: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomNotchedShape extends NotchedShape {
  const CustomNotchedShape();
  @override
  Path getOuterPath(Rect host, Rect? guest) {
    if (guest == null || !guest.overlaps(host)) {
      return Path()..addRRect(RRect.fromRectAndRadius(host, Radius.circular(AppTheme.radiusRound)));
    }
    final notchRadius = guest.width / 2.0 + AppTheme.spacingMd;
    final notchCenterX = host.center.dx;

    return Path()
      ..moveTo(host.left, host.top)
      ..lineTo(notchCenterX - notchRadius, host.top)
      ..arcToPoint(Offset(notchCenterX + notchRadius, host.top),
          radius: Radius.circular(notchRadius), clockwise: false)
      ..lineTo(host.right, host.top)
      ..lineTo(host.right, host.bottom)
      ..lineTo(host.left, host.bottom)
      ..close();
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData? selectedIcon;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    this.selectedIcon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 88,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: selected ? AppTheme.primary.withValues(alpha: 0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: HugeIcon(
                  icon: selected ? (selectedIcon ?? icon) : icon,
                  key: ValueKey(selected),
                  size: selected ? 26 : 24,
                  color: selected ? AppTheme.primary : AppTheme.textSecondary.withValues(alpha: 0.8),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}