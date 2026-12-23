import 'package:flutter/material.dart';
import 'package:asadero/core/colores.dart';
import 'package:asadero/core/icono_ingrediente.dart';

// Medallón con borde crema y el dibujo del plato (según su nombre)
class IconoPedido extends StatelessWidget {
  final String nombre; // nombre del plato
  final String? emoji; // para usar un dibujo fijo
  final double tamano;

  const IconoPedido({super.key, this.nombre = '', this.emoji, this.tamano = 46});

  @override
  Widget build(BuildContext context) {
    var dibujo = emoji ?? iconoIngrediente(nombre);
    if (dibujo == iconoPorDefecto) dibujo = '🍽️';

    return Container(
      width: tamano,
      height: tamano,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.redPrayerFlag, AppColors.asphalt],
        ),
        border: Border.all(color: AppColors.goldSand, width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Text(dibujo, style: TextStyle(fontSize: tamano * 0.48)),
    );
  }
}
