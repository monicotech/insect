import 'package:flutter/material.dart';
import 'dart:io';

class PhotoPreviewBackground extends StatelessWidget {
  final String imagePath;

  const PhotoPreviewBackground({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Image de fond
        Positioned.fill(
          child: Image.file(File(imagePath), fit: BoxFit.cover),
        ),

        // Overlay semi-transparent
        Positioned.fill(
          child: Container(color: Colors.black.withValues(alpha: 0.6)),
        ),
      ],
    );
  }
}
