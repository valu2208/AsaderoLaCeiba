import 'package:flutter/material.dart';
import 'package:asadero/core/colores.dart';

// Botón grande para elegir cómo se va a pagar (transferencia o efectivo)
class OpcionMetodoPago extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final bool seleccionada;
  final VoidCallback onTap;

  const OpcionMetodoPago({
    super.key,
    required this.icono,
    required this.titulo,
    required this.seleccionada,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
          decoration: BoxDecoration(
            color: seleccionada ? AppColors.redPrayerFlag : AppColors.earthBrown,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: seleccionada ? AppColors.goldSand : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(icono, color: AppColors.goldSand, size: 32),
              const SizedBox(height: 8),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}