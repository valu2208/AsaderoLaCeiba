import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:asadero/componentes/opcion_metodo_pago.dart';
import 'package:asadero/componentes/qr_pago.dart';
import 'package:asadero/componentes/selector_comprobante.dart';
import 'package:asadero/core/colores.dart';
import 'package:asadero/core/traducciones.dart';
import 'package:asadero/services/pedido_service.dart';

class PagarPedido extends StatefulWidget {
  final int pedidoId;
  final String total;

  const PagarPedido({super.key, required this.pedidoId, required this.total});

  @override
  State<PagarPedido> createState() => _PagarPedidoState();
}

class _PagarPedidoState extends State<PagarPedido> {
  final _picker = ImagePicker();
  XFile? _comprobante;
  bool _enviando = false;
  // null = todavía no elige; 'transferencia' o 'efectivo'
  String? _metodo;

  void _mensaje(String texto, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto),
        backgroundColor: error ? AppColors.redPrayerFlag : Colors.green,
      ),
    );
  }

  Future<void> _elegir() async {
    try {
      final imagen = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (imagen != null && mounted) setState(() => _comprobante = imagen);
    } catch (_) {
      _mensaje(texto('error_seleccionar_imagen'), error: true);
    }
  }

  Future<void> _enviar() async {
    if (_comprobante == null) {
      _mensaje(texto('selecciona_comprobante'), error: true);
      return;
    }

    setState(() => _enviando = true);
    try {
      await PedidoService().subirComprobante(
        pedidoId: widget.pedidoId,
        imagen: _comprobante!,
      );
      if (!mounted) return;
      _mensaje(texto('pedido_comprobante_enviado'));
      Navigator.pop(context, true);
    } catch (_) {
      _mensaje(texto('error_enviar_comprobante'), error: true);
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  Future<void> _confirmarEfectivo() async {
    setState(() => _enviando = true);
    try {
      await PedidoService().pagarEnEfectivo(widget.pedidoId);
      if (!mounted) return;
      _mensaje(texto('pago_efectivo_registrado'));
      Navigator.pop(context, true);
    } catch (e) {
      final detalle = e.toString().replaceFirst('Exception: ', '');
      _mensaje(
        detalle.isEmpty ? texto('error_pago_efectivo') : detalle,
        error: true,
      );
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  Widget _botonPrincipal(String etiqueta, VoidCallback alPulsar) {
    return ElevatedButton(
      onPressed: _enviando ? null : alPulsar,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.redPrayerFlag,
        padding: const EdgeInsets.symmetric(vertical: 15),
      ),
      child: _enviando
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
          : Text(
              etiqueta,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }

  // Transferencia: el flujo de siempre (QR + comprobante)
  List<Widget> _transferencia() {
    return [
      const QrPago(),
      const SizedBox(height: 20),
      SelectorComprobante(
        comprobante: _comprobante,
        deshabilitado: _enviando,
        onElegir: _elegir,
      ),
      const SizedBox(height: 24),
      _botonPrincipal(texto('enviar_comprobante'), _enviar),
    ];
  }

  // Efectivo: no hay QR; se le dice cuánto debe pagar
  List<Widget> _efectivo() {
    return [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.earthBrown,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.payments_outlined, color: AppColors.goldSand, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                texto('pago_efectivo_info').replaceAll('{total}', widget.total),
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      _botonPrincipal(texto('confirmar_efectivo'), _confirmarEfectivo),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.asphalt,
      appBar: AppBar(
        backgroundColor: AppColors.earthBrown,
        foregroundColor: AppColors.goldSand,
        title: Text('${texto('pagar_cuenta')} #${widget.pedidoId}'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            '${texto('total')}: ${widget.total}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.goldSand,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            texto('pago_pregunta'),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              OpcionMetodoPago(
                icono: Icons.qr_code_2,
                titulo: texto('pago_transferencia'),
                seleccionada: _metodo == 'transferencia',
                onTap: () => setState(() => _metodo = 'transferencia'),
              ),
              const SizedBox(width: 12),
              OpcionMetodoPago(
                icono: Icons.payments_outlined,
                titulo: texto('pago_efectivo'),
                seleccionada: _metodo == 'efectivo',
                onTap: () => setState(() => _metodo = 'efectivo'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (_metodo == 'transferencia') ..._transferencia(),
          if (_metodo == 'efectivo') ..._efectivo(),
        ],
      ),
    );
  }
}
