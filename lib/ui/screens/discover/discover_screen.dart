import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import '../../../controllers/discover_controller.dart';
import '../../widgets/discover/discover_app_bar.dart';
import '../../widgets/discover/discover_articles.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DiscoverController>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Container(
        decoration: _buildBackgroundGradient(),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              const DiscoverAppBar(),
              SliverToBoxAdapter(
                child: DiscoverArticles(
                  controller: controller,
                  fadeAnimation: _fadeAnimation,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildBackgroundGradient() {
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppTheme.background,
          AppTheme.surfaceVariant.withValues(alpha: 0.3),
          AppTheme.primary.withValues(alpha: 0.05),
        ],
      ),
    );
  }
}
