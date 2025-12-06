import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:insect_id/controllers/library_controller.dart';
import 'package:insect_id/core/theme/app_theme.dart';
import '../../widgets/library/library_app_bar.dart';
import '../../widgets/library/library_content.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final LibraryController _libraryController = Get.put(LibraryController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: const LibraryAppBar(),
      body: LibraryContent(libraryController: _libraryController),
    );
  }
}
