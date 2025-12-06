import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/identification_result.dart';
import '../widgets/insect_detail/insect_detail_app_bar.dart';
import '../widgets/insect_detail/insect_detail_cards.dart';

class InsectDetailScreen extends StatefulWidget {
  final IdentificationResult result;
  final String? imagePath;

  const InsectDetailScreen({super.key, required this.result, this.imagePath});

  @override
  State<InsectDetailScreen> createState() => _InsectDetailScreenState();
}

class _InsectDetailScreenState extends State<InsectDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.elasticOut),
        );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: _buildBackgroundGradient(),
        child: SafeArea(
          top: false,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              InsectDetailAppBar(
                result: widget.result,
                imagePath: widget.imagePath,
                fadeAnimation: _fadeAnimation,
                slideAnimation: _slideAnimation,
              ),
              SliverToBoxAdapter(
                child: InsectDetailCards(
                  result: widget.result,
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
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF0F9FF), // Light cyan
          Color(0xFFECFDF5), // Light emerald
          AppTheme.primary, // Light amber
        ],
      ),
    );
  }
}
