import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// Al tocar la card se hunde e inclina un poco y vuelve a su lugar.
// No roba el toque: los botones e InkWell de adentro siguen funcionando.
class TarjetaAnimada extends StatefulWidget {
  final Widget child;

  const TarjetaAnimada({super.key, required this.child});

  @override
  State<TarjetaAnimada> createState() => _TarjetaAnimadaState();
}

class _TarjetaAnimadaState extends State<TarjetaAnimada>
    with SingleTickerProviderStateMixin {
  late final AnimationController _control = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 110),
    reverseDuration: const Duration(milliseconds: 220),
  );
  Offset _inicio = Offset.zero;

  // Con un toque rápido termina de hundirse antes de volver
  Future<void> _soltar() async {
    await _control.forward().orCancel.catchError((_) {});
    if (mounted) _control.reverse();
  }

  @override
  void dispose() {
    _control.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Respeta a quien desactivó las animaciones en el celular
    if (MediaQuery.of(context).disableAnimations) return widget.child;

    return Listener(
      onPointerDown: (e) {
        _inicio = e.position;
        _control.forward();
      },
      // Si el dedo se desliza (está haciendo scroll), la card se suelta
      onPointerMove: (e) {
        if ((e.position - _inicio).distance > kTouchSlop) _control.reverse();
      },
      onPointerUp: (e) {
        if ((e.position - _inicio).distance <= kTouchSlop) _soltar();
      },
      onPointerCancel: (_) => _control.reverse(),
      child: AnimatedBuilder(
        animation: _control,
        child: widget.child,
        builder: (context, hijo) {
          final t = Curves.easeOut.transform(_control.value);
          return Transform.rotate(
            angle: -0.012 * t,
            child: Transform.scale(scale: 1 - 0.04 * t, child: hijo),
          );
        },
      ),
    );
  }
}
