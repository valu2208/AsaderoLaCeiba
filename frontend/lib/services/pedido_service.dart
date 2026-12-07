import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:asadero/core/carrito_estado.dart';
import 'package:asadero/services/api_config.dart';
import 'package:asadero/services/user_service.dart';

class PedidoService {
  // El método de pago ya no se elige aquí: se define al final, cuando el
  // cliente sube su comprobante. La mesa sí es obligatoria.
  Future<int> realizarPedido(
    List<CarritoItem> items, {
    required int mesa,
  }) async {
    if (items.isEmpty) {
      throw Exception('El carrito está vacío.');
    }

    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final prefs = await SharedPreferences.getInstance();
    final telefono = prefs.getString('user_telefono') ?? '';

    final productos = <Map<String, dynamic>>[];
    double total = 0;

    for (final item in items) {
      final id = int.tryParse(item.productoId);
      final precioTexto = item.precio.replaceAll(RegExp(r'[^0-9]'), '');
      final precio = double.tryParse(precioTexto);

      if (id == null || precio == null || precio <= 0) {
        throw Exception('No se pudo validar el producto ${item.nombre}.');
      }

      productos.add({
        'producto_id': id,
        'cantidad': item.cantidad,
        'precio_unitario': precio,
      });

      total += precio * item.cantidad;
    }

    final respuesta = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/pedidos'),
      headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
      body: jsonEncode({
        'total': total,
        'moneda_pago': 'COP',
        'numero_mesa': mesa,
        'telefono': telefono.isEmpty ? null : telefono,
        'productos': productos,
      }),
    );

    Map<String, dynamic> datos;

    try {
      datos = Map<String, dynamic>.from(jsonDecode(respuesta.body));
    } catch (_) {
      throw Exception(
        'El servidor respondió inesperadamente '
        '(código ${respuesta.statusCode}).',
      );
    }

    if (respuesta.statusCode != 201) {
      throw Exception(
        datos['error'] ?? datos['message'] ?? 'No se pudo registrar el pedido.',
      );
    }

    final pedido = datos['pedido'];

    if (pedido is! Map || pedido['id'] == null) {
      throw Exception('El servidor no devolvió el identificador del pedido.');
    }

    return (pedido['id'] as num).toInt();
  }

  // Números de mesa que ya tienen un pedido sin pagar.
  // Si falla la consulta devuelve vacío; el servidor igual valida al pedir.
  Future<Set<int>> mesasOcupadas() async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) return <int>{};

    try {
      final respuesta = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/api/pedidos/mesas-ocupadas'),
        headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
      );

      if (respuesta.statusCode != 200) return <int>{};

      final datos = jsonDecode(respuesta.body);
      if (datos is! List) return <int>{};

      return datos.map((m) => (m as num).toInt()).toSet();
    } catch (_) {
      return <int>{};
    }
  }

  // El cliente avisa que pagará en efectivo: no hay QR ni comprobante
  Future<void> pagarEnEfectivo(int pedidoId) async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final respuesta = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/api/pedidos/$pedidoId/pago-efectivo'),
      headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
    );

    if (respuesta.statusCode != 200) {
      String mensaje = 'No se pudo registrar el pago en efectivo.';

      try {
        final datos = jsonDecode(respuesta.body);
        if (datos is Map) mensaje = datos['error'] ?? datos['message'] ?? mensaje;
      } catch (_) {}

      throw Exception(mensaje);
    }
  }

  Future<void> subirComprobante({
    required int pedidoId,
    required XFile imagen,
  }) async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final uri = Uri.parse(
      '${ApiConfig.baseUrl}/api/pedidos/$pedidoId/comprobante',
    );

    final solicitud = http.MultipartRequest('POST', uri);

    final headers = Map<String, String>.from(ApiConfig.headers);

    // MultipartRequest establece automáticamente su propio Content-Type.
    headers.removeWhere((key, value) => key.toLowerCase() == 'content-type');

    headers['Authorization'] = 'Bearer $token';
    solicitud.headers.addAll(headers);

    solicitud.files.add(
      await http.MultipartFile.fromPath('comprobante', imagen.path),
    );

    final respuesta = await solicitud.send();
    final cuerpo = await respuesta.stream.bytesToString();

    if (respuesta.statusCode != 200 && respuesta.statusCode != 201) {
      String mensaje = 'No se pudo subir el comprobante.';

      try {
        final datos = jsonDecode(cuerpo);
        if (datos is Map) {
          mensaje = datos['error'] ?? datos['message'] ?? mensaje;
        }
      } catch (_) {}

      throw Exception(mensaje);
    }
  }

  Future<List<Map<String, dynamic>>> obtenerMisPedidos() async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final respuesta = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/api/pedidos/mis-pedidos'),
      headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
    );

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudo cargar el historial de pedidos.');
    }

    final datos = jsonDecode(respuesta.body);

    if (datos is! List) {
      throw Exception('La respuesta del historial no es válida.');
    }

    return datos.map((pedido) => Map<String, dynamic>.from(pedido)).toList();
  }

  // Ocultar todos los pedidos del historial del cliente.
  Future<void> limpiarHistorial() async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final respuesta = await http.delete(
      Uri.parse('${ApiConfig.baseUrl}/api/pedidos/mis-pedidos/historial'),
      headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
    );

    if (respuesta.statusCode != 200) {
      String mensaje = 'No se pudo limpiar el historial.';

      try {
        final datos = jsonDecode(respuesta.body);
        mensaje = datos['error'] ?? mensaje;
      } catch (_) {}

      throw Exception(mensaje);
    }
  }

  Future<void> cancelarPedido(int id) async {
    final token = await UserService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Tu sesión ha expirado. Inicia sesión nuevamente.');
    }

    final respuesta = await http.patch(
      Uri.parse('${ApiConfig.baseUrl}/api/pedidos/$id/cancelar'),
      headers: {...ApiConfig.headers, 'Authorization': 'Bearer $token'},
    );

    if (respuesta.statusCode != 200) {
      String mensaje = 'No se pudo cancelar el pedido.';

      try {
        final datos = jsonDecode(respuesta.body);
        mensaje = datos['error'] ?? mensaje;
      } catch (_) {}

      throw Exception(mensaje);
    }
  }
}