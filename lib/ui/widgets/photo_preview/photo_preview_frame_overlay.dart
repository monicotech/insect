import 'package:flutter/material.dart';

class PhotoPreviewFrameOverlay extends StatelessWidget {
  const PhotoPreviewFrameOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Cadre de guidage par-dessus (non interactif)
        Center(
          child: IgnorePointer(
            child: Container(
              width: 320,
              height: 400,
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 3),
              ),
            ),
          ),
        ),

        // Overlay du cadre avec coins
        Center(
          child: Container(
            width: 320,
            height: 400,
            margin: const EdgeInsets.symmetric(horizontal: 30),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Stack(
              children: [
                // Coin supérieur gauche
                _buildCorner(
                  top: -3,
                  left: -3,
                  borderSides: const [
                    FrameBorderSide.top,
                    FrameBorderSide.left,
                  ],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                  ),
                ),
                // Coin supérieur droit
                _buildCorner(
                  top: -3,
                  right: -3,
                  borderSides: const [
                    FrameBorderSide.top,
                    FrameBorderSide.right,
                  ],
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                  ),
                ),
                // Coin inférieur gauche
                _buildCorner(
                  bottom: -3,
                  left: -3,
                  borderSides: const [
                    FrameBorderSide.bottom,
                    FrameBorderSide.left,
                  ],
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                  ),
                ),
                // Coin inférieur droit
                _buildCorner(
                  bottom: -3,
                  right: -3,
                  borderSides: const [
                    FrameBorderSide.bottom,
                    FrameBorderSide.right,
                  ],
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCorner({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required List<FrameBorderSide> borderSides,
    required BorderRadius borderRadius,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          border: Border(
            top: borderSides.contains(FrameBorderSide.top)
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            bottom: borderSides.contains(FrameBorderSide.bottom)
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            left: borderSides.contains(FrameBorderSide.left)
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
            right: borderSides.contains(FrameBorderSide.right)
                ? const BorderSide(color: Colors.white, width: 4)
                : BorderSide.none,
          ),
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}

enum FrameBorderSide { top, bottom, left, right }
