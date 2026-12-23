import 'package:asadero/componentes/tarjeta_animada.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:asadero/core/colores.dart';
import 'package:asadero/core/formato.dart';
import 'package:asadero/componentes/imagen_adaptable.dart';
import 'package:asadero/services/chat_service.dart';

// Tarjeta de un plato dentro del chat: foto, nombre, precio y descripción
class TarjetaProductoChat extends StatelessWidget {
  final ProductoChat producto;

  const TarjetaProductoChat({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return TarjetaAnimada(child: Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.demonicPresence,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 68,
              height: 68,
              child: ImagenAdaptable(
                ruta: producto.imagenUrl ?? '',
                ancho: 68,
                alto: 68,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.josefinSans(
                    color: AppColors.goldSand,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatoPesos(producto.precio)} COP',
                  style: GoogleFonts.josefinSans(
                    color: const Color(0xFFFF8A7A),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (producto.descripcion.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    producto.descripcion,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.josefinSans(
                      color: AppColors.goldSand.withValues(alpha: 0.75),
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
