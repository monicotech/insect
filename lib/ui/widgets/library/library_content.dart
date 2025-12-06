import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/library_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../screens/library/history_tab.dart';

class LibraryContent extends StatelessWidget {
  final LibraryController libraryController;

  const LibraryContent({
    super.key,
    required this.libraryController,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (libraryController.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
          ),
        );
      }

      return const HistoryTab();
    });
  }
}
