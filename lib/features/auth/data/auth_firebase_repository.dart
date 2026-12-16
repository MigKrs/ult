import 'package:firebase_auth/firebase_auth.dart';

import '../domain/auth_repository.dart';
import '../domain/usuario.dart';

class AuthFirebaseRepository implements AuthRepository {
  AuthFirebaseRepository(this._auth);

  final FirebaseAuth _auth;

  Usuario _mapear(User user) => Usuario(
    id: user.uid,
    correo: user.email ?? '',
    nombre: user.displayName ?? '',
  );

  @override
  Stream<Usuario?> get cambiosSesion => _auth.authStateChanges().map(
    (user) => user == null ? null : _mapear(user),
  );

  User? get usuarioActual => _auth.currentUser;

  @override
  Future<Usuario> iniciarSesion(String correo, String contrasena) async {
    final resultado = await _auth.signInWithEmailAndPassword(
      email: correo.trim(),
      password: contrasena,
    );
    return _mapear(resultado.user!);
  }

  @override
  Future<Usuario> registrar(String correo, String contrasena) async {
    final resultado = await _auth.createUserWithEmailAndPassword(
      email: correo.trim(),
      password: contrasena,
    );
    return _mapear(resultado.user!);
  }

  @override
  Future<void> cerrarSesion() => _auth.signOut();
}
