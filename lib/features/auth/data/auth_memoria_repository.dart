import 'dart:async';

import '../domain/auth_repository.dart';
import '../domain/usuario.dart';

/// Respaldo de demostración local. No persiste usuarios ni contraseñas.
class AuthMemoriaRepository implements AuthRepository {
  final _sesion = StreamController<Usuario?>.broadcast();
  final Map<String, String> _cuentas = {};
  Usuario? _actual;

  @override
  Stream<Usuario?> get cambiosSesion => _sesion.stream;

  void publicarSesionActual() => _sesion.add(_actual);

  @override
  Future<Usuario> iniciarSesion(String correo, String contrasena) async {
    final correoLimpio = correo.trim();
    if (_cuentas[correoLimpio] != contrasena) {
      throw const AuthLocalException('El correo o la contraseña no coinciden.');
    }
    _actual = Usuario(
      id: 'demo-${correoLimpio.hashCode}',
      correo: correoLimpio,
    );
    return _actual!;
  }

  @override
  Future<Usuario> registrar(String correo, String contrasena) async {
    final correoLimpio = correo.trim();
    if (_cuentas.containsKey(correoLimpio)) {
      throw const AuthLocalException('Ese correo ya tiene una cuenta.');
    }
    _cuentas[correoLimpio] = contrasena;
    _actual = Usuario(
      id: 'demo-${correoLimpio.hashCode}',
      correo: correoLimpio,
    );
    _sesion.add(_actual);
    return _actual!;
  }

  @override
  Future<void> cerrarSesion() async {
    _actual = null;
    _sesion.add(null);
  }

  Future<void> dispose() => _sesion.close();
}

class AuthLocalException implements Exception {
  const AuthLocalException(this.mensaje);
  final String mensaje;
}
