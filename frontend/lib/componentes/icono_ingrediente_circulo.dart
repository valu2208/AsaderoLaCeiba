import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:asadero/core/colores.dart';
import 'package:asadero/core/icono_ingrediente.dart';

// Emoji del ingrediente; si no hay uno para su nombre, se crea solo un logo
// con sus iniciales y un color propio (siempre el mismo para ese nombre)
class IconoIngredienteCirculo extends StatelessWidget {
  final String nombre;

  const IconoIngredienteCirculo({super.key, required this.nombre});

  static const _colores = [
    Color(0xFF2E7D32), Color(0xFF1565C0), Color(0xFF6A1B9A),
    Color(0xFFE65100), Color(0xFF00695C), Color(0xFFAD1457),
  ];

  String get _iniciales => nombreSinEmoji(nombre)
      .split(' ')
      .where((p) => p.length > 2)
      .take(2)
      .map((p) => p.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final icono = iconoIngrediente(nombre);
    final generado = icono == iconoPorDefecto && _iniciales.isNotEmpty;
    final suma = nombre.toLowerCase().codeUnits.fold(0, (a, b) => a + b);

    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: generado
            ? _colores[suma % _colores.length]
            : AppColors.goldSand.withValues(alpha: 0.15),
        border: Border.all(color: AppColors.goldSand, width: 1.5),
      ),
      child: Text(
        generado ? _iniciales : icono,
        style: generado
            ? GoogleFonts.josefinSans(
                color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)
            : const TextStyle(fontSize: 22),
      ),
    );
  }
}
