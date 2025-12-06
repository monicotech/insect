import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../core/theme/app_theme.dart';
import '../../screens/discover/discover_screen.dart';

class LibraryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const LibraryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.surfaceContainer,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0, // Remove extra spacing
      toolbarHeight: 56, // Standard height
      title: Text(
        'history'.tr,
        style: AppTheme.textTheme.headlineMedium?.copyWith(
          color: AppTheme.textPrimary,
        ),
      ),
      centerTitle: true,
      actions: [
        // Bouton pour aller au discover screen
        Padding(
          padding: const EdgeInsets.only(right: 8), // Reduced padding
          child: IconButton(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedCompass,
              color: AppTheme.primary,
              size: 26, // Slightly bigger icon
            ),
            onPressed: () => Get.to(() => const DiscoverScreen()),
            tooltip: 'discover'.tr,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
