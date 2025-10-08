import 'package:flutter/material.dart';

class SiadeBackground extends StatelessWidget {
  final Widget child;

  const SiadeBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF000080), // Bleu foncé (Navy)
            Color(0xFF0084D6), // Bleu moyen
            Color(0xFF81A3C5), // Bleu clair
            Color(0xFFD47890), // Rose/Rouge clair
          ],
          stops: [0.0, 0.4, 0.7, 1.0],
        ),
        // gradient: LinearGradient(
        //   begin: Alignment.topCenter,
        //   end: Alignment.bottomCenter,
        //   colors: [
        //     Color(0xFF000080), // Bleu foncé
        //     Color(0xFF0084D6), // Bleu moyen
        //     Color(0xFF81A3C5), // Bleu clair
        //   ],
        //   stops: [0.0, 0.5, 1.0],
        // ),
        // gradient: LinearGradient(
        //   begin: Alignment(-1.0, -1.0),
        //   end: Alignment(1.0, 1.0),
        //   colors: [
        //     Color(0xFF000080), // Navy
        //     Color(0xFF0084D6), // Bleu
        //     Color(0xFFD47890), // Rose
        //   ],
        //   stops: [0.0, 0.6, 1.0],
        // ),
        // gradient: RadialGradient(
        //   center: Alignment.topLeft,
        //   radius: 2.0,
        //   colors: [
        //     Color(0xFF81A3C5), // Bleu clair au centre
        //     Color(0xFF0084D6), // Bleu moyen
        //     Color(0xFF000080), // Navy aux bords
        //   ],
        //   stops: [0.0, 0.5, 1.0],
        // ),
      ),
      child: child,
    );
  }
}
