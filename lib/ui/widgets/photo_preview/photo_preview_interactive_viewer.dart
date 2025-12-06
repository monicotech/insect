import 'package:flutter/material.dart';
import 'dart:io';

class PhotoPreviewInteractiveViewer extends StatelessWidget {
  final String imagePath;
  final TransformationController transformationController;

  const PhotoPreviewInteractiveViewer({
    super.key,
    required this.imagePath,
    required this.transformationController,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return InteractiveViewer(
            transformationController: transformationController,
            boundaryMargin: const EdgeInsets.all(50),
            minScale: 0.5,
            maxScale: 3.0,
            panEnabled: true,
            scaleEnabled: true,
            constrained: true,
            child: SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: Center(
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
