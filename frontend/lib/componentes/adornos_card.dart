import 'package:flutter/material.dart';

// Círculos de adorno de las cards del Menú
class AdornosCard extends StatelessWidget {
  final double alto;

  const AdornosCard({super.key, required this.alto});

  Widget _adorno(double diametro, double opacidad) {
    return Container(
      width: diametro,
      height: diametro,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacidad),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Positioned(right: -alto * 0.35, top: -alto * 0.30, child: _adorno(alto * 1.35, 0.10)),
          Positioned(left: -alto * 0.25, bottom: -alto * 0.45, child: _adorno(alto * 0.9, 0.07)),
        ],
      ),
    );
  }
}
