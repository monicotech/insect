import 'package:flutter/material.dart';
import '../widgets/photo_preview/photo_preview_background.dart';
import '../widgets/photo_preview/photo_preview_controls.dart';
import '../widgets/photo_preview/photo_preview_instructions.dart';
import '../widgets/photo_preview/photo_preview_interactive_viewer.dart';
import '../widgets/photo_preview/photo_preview_frame_overlay.dart';
import '../widgets/photo_preview/photo_preview_action_buttons.dart';

class PhotoPreviewScreen extends StatefulWidget {
  final String imagePath;
  final VoidCallback onRetake;
  final VoidCallback onConfirm;

  const PhotoPreviewScreen({
    super.key,
    required this.imagePath,
    required this.onRetake,
    required this.onConfirm,
  });

  @override
  State<PhotoPreviewScreen> createState() => _PhotoPreviewScreenState();
}

class _PhotoPreviewScreenState extends State<PhotoPreviewScreen> {
  final TransformationController _transformationController =
      TransformationController();

  @override
  void initState() {
    super.initState();
    // S'assurer que l'image est centrée au chargement
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _transformationController.value = Matrix4.identity();
      }
    });
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  /// Remet l'image à sa position et zoom initial
  void _resetImageTransform() {
    _transformationController.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background
          PhotoPreviewBackground(imagePath: widget.imagePath),

          // Controls
          PhotoPreviewControls(onReset: _resetImageTransform),

          // Instructions
          const PhotoPreviewInstructions(),

          // Interactive viewer
          PhotoPreviewInteractiveViewer(
            imagePath: widget.imagePath,
            transformationController: _transformationController,
          ),

          // Frame overlay
          const PhotoPreviewFrameOverlay(),

          // Action buttons
          PhotoPreviewActionButtons(
            onRetake: widget.onRetake,
            onConfirm: widget.onConfirm,
          ),
        ],
      ),
    );
  }
}
