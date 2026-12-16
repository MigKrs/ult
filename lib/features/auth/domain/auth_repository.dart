import 'usuario.dart';

abstract interface class AuthRepository {
  Stream<Usuario?> get cambiosSesion;
  Future<Usuario> iniciarSesion(String correo, String contrasena);
  Future<Usuario> registrar(String correo, String contrasena);
  Future<void> cerrarSesion();
}
