import 'package:flutter/material.dart';
import 'package:asadero/pantallas/login.dart';
import 'package:asadero/services/user_service.dart';

// true si hay una sesión iniciada
Future<bool> haySesion() async {
  final token = await UserService.getToken();
  return token != null && token.isNotEmpty;
}

// Para pantallas que solo son de usuarios con cuenta (perfil, historial...).
// Si no hay sesión, cambia la pantalla actual por el inicio de sesión y
// devuelve false; así nadie entra por otro camino sin haberse registrado.
Future<bool> exigirSesionOLogin(BuildContext context) async {
  if (await haySesion()) return true;
  if (!context.mounted) return false;

  Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (_) => const Login()),
  );
  return false;
}
