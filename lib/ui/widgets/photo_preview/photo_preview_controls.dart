import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PhotoPreviewControls extends StatelessWidget {
  final VoidCallback onReset;

  const PhotoPreviewControls({
    super.key,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Bouton fermer
        Positioned(
          top: 60,
          left: 20,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(25),
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.close, color: Colors.white, size: 28),
            ),
          ),
        ),

        // Bouton reset position/zoom
        Positioned(
          top: 60,
          right: 20,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(25),
            ),
            child: IconButton(
              onPressed: onReset,
              icon: const Icon(
                Icons.center_focus_strong,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
