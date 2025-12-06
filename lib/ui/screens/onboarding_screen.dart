import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/controllers/settings_controller.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import 'package:insect_id/ui/screens/paywall_screen.dart';
import 'package:get_storage/get_storage.dart';

import '../../core/routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final SettingsController _settingsController = Get.find<SettingsController>();
  int _currentPage = 0;

  List<OnboardingData> get _pages => [
    OnboardingData(
      title: "onboarding_title_1".tr,
      subtitle: "onboarding_subtitle_1".tr,
      description: "onboarding_description_1".tr,
      imagePath: "assets/onboardin/onboardin1.png",
    ),
    OnboardingData(
      title: "onboarding_title_2".tr,
      subtitle: "onboarding_subtitle_2".tr,
      description: "onboarding_description_2".tr,
      imagePath: "assets/onboardin/onboardin2.png",
    ),
    OnboardingData(
      title: "onboarding_title_3".tr,
      subtitle: "onboarding_subtitle_3".tr,
      description: "onboarding_description_3".tr,
      imagePath: "assets/onboardin/onboardin3.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.spacingXl),
          child: Column(
            children: [
              SizedBox(height: AppTheme.spacingXxl),

              // Indicateurs de progression
              _buildPageIndicators(),

              SizedBox(height: AppTheme.spacingXxl),

              // Titre principal avec dégradé
              _buildAppTitle(),

              SizedBox(height: AppTheme.spacingMd),

              // Carrousel d'images
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    return _buildImageCard(_pages[index]);
                  },
                ),
              ),

              SizedBox(height: AppTheme.spacingMd),
              // Sous-titre dynamique
              _buildSubtitle(),

              SizedBox(height: AppTheme.spacingXxl),

              // Bouton Get Started
              _buildGetStartedButton(),

              SizedBox(height: AppTheme.spacingXxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppTitle() {
    return Text(
      'app_title'.tr,
      style: AppTheme.textTheme.headlineLarge?.copyWith(
        color: AppTheme.primary,
        letterSpacing: -1.0,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildSubtitle() {
    return Text(
      _pages[_currentPage].description,
      style: AppTheme.textTheme.bodyLarge?.copyWith(
        color: AppTheme.textSecondary,
        height: 1.5,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildImageCard(OnboardingData data) {
    return Center(
      child: Container(
        width: double.infinity,
        height: 400,
        margin: EdgeInsets.symmetric(horizontal: AppTheme.spacingLg),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              blurRadius: AppTheme.elevationLg,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.radiusXxl),
          child: Image.asset(
            data.imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: AppTheme.surfaceVariant,
                child: Center(
                  child: Icon(
                    Icons.image,
                    size: 80,
                    color: AppTheme.textSecondary,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: AppTheme.spacingXs),
          width: _currentPage == index ? 32 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? AppTheme.primary : AppTheme.border,
            borderRadius: BorderRadius.circular(AppTheme.radiusXs),
          ),
        ),
      ),
    );
  }

  Widget _buildGetStartedButton() {
    return Container(
      width: double.infinity,
      height: 75,
      decoration: AppTheme.primaryButtonDecoration,
      child: ElevatedButton(
        onPressed: () async {
          if (_currentPage == _pages.length - 1) {
            await _settingsController.markFirstLaunchComplete();
            final box = GetStorage();
            box.write('onboarding_done', true);
            // Afficher le paywall (non-forcé, avec bouton close)
            Get.off(() => const PaywallScreen(forced: false));
          } else {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppTheme.textOnPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusRound),
          ),
        ),
        child: Text(
          _currentPage == _pages.length - 1 ? 'get_started'.tr : 'next'.tr,
          style: AppTheme.textTheme.labelLarge?.copyWith(
            color: AppTheme.textOnPrimary,
            fontWeight:
                FontWeight.w700, // Bold weight for Quicksand button text
            fontSize: (AppTheme.textTheme.labelLarge?.fontSize ?? 20) + 11,
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String description;
  final String imagePath;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imagePath,
  });
}
