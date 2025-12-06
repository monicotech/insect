import 'package:flutter/material.dart';

class PaywallBackground extends StatelessWidget {
  const PaywallBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image with overlay
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            // Remplacez par votre image d'arrière-plan
            image: DecorationImage(
              image: AssetImage(
                'assets/images/insect_background.png',
              ), // Votre image ici
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Dark overlay
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.3),
                Colors.black.withOpacity(0.7),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
