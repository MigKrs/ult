import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_memoria_repository.dart';
import '../domain/auth_repository.dart';
import '../domain/usuario.dart';

sealed class SesionEvento {
  const SesionEvento();
}

final class VerificarSesion extends SesionEvento {
  const VerificarSesion();
}

final class IniciarSesion extends SesionEvento {
  const IniciarSesion(this.correo, this.contrasena);
  final String correo;
  final String contrasena;
}

final class RegistrarUsuario extends SesionEvento {
  const RegistrarUsuario(this.correo, this.contrasena);
  final String correo;
  final String contrasena;
}

final class CerrarSesion extends SesionEvento {
  const CerrarSesion();
}

final class SesionCambiada extends SesionEvento {
  const SesionCambiada(this.usuario);
  final Usuario? usuario;
}

sealed class SesionEstado {
  const SesionEstado();
}

final class SesionVerificando extends SesionEstado {
  const SesionVerificando();
}

final class SesionIniciando extends SesionEstado {
  const SesionIniciando();
}

final class SesionRegistrando extends SesionEstado {
  const SesionRegistrando();
}

final class SesionSinUsuario extends SesionEstado {
  const SesionSinUsuario();
}

final class SesionConUsuario extends SesionEstado {
  const SesionConUsuario(this.usuario);
  final Usuario usuario;
}

final class SesionError extends SesionEstado {
  const SesionError(this.mensaje);
  final String mensaje;
}

class SesionBloc extends Bloc<SesionEvento, SesionEstado> {
  SesionBloc(this._repositorio) : super(const SesionVerificando()) {
    on<VerificarSesion>((_, emit) async {
      _suscripcion ??= _repositorio.cambiosSesion.listen(
        (usuario) => add(SesionCambiada(usuario)),
        onError: (Object error) => add(SesionCambiada(null)),
      );
      if (_repositorio is AuthMemoriaRepository) {
        _repositorio.publicarSesionActual();
      }
    });
    on<SesionCambiada>(
      (event, emit) => emit(
        event.usuario == null
            ? const SesionSinUsuario()
            : SesionConUsuario(event.usuario!),
      ),
    );
    on<IniciarSesion>(
      (event, emit) => _ejecutar(
        emit,
        () => _repositorio.iniciarSesion(event.correo, event.contrasena),
        const SesionIniciando(),
      ),
    );
    on<RegistrarUsuario>(
      (event, emit) => _ejecutar(
        emit,
        () => _repositorio.registrar(event.correo, event.contrasena),
        const SesionRegistrando(),
      ),
    );
    on<CerrarSesion>((_, emit) async {
      await _repositorio.cerrarSesion();
      if (_repositorio is AuthMemoriaRepository) {
        emit(const SesionSinUsuario());
      }
    });
    add(const VerificarSesion());
  }

  final AuthRepository _repositorio;
  StreamSubscription<Usuario?>? _suscripcion;

  Future<void> _ejecutar(
    Emitter<SesionEstado> emit,
    Future<Usuario> Function() accion,
    SesionEstado cargando,
  ) async {
    emit(cargando);
    try {
      emit(SesionConUsuario(await accion()));
    } catch (error) {
      emit(SesionError(_mensajeAuth(error)));
    }
  }

  String _mensajeAuth(Object error) {
    final codigo = error is FirebaseAuthException ? error.code : null;
    return switch (codigo) {
      'invalid-email' => 'Revisa el formato del correo.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'El correo o la contraseña no coinciden.',
      'email-already-in-use' => 'Ese correo ya tiene una cuenta.',
      'weak-password' => 'Usa una contraseña de al menos 8 caracteres.',
      'network-request-failed' =>
        'Revisa tu conexión a internet e inténtalo de nuevo.',
      _ =>
        error.toString().contains('AuthLocalException')
            ? error.toString().replaceFirst('Instance of ', '')
            : 'No se pudo completar el acceso. Revisa tus datos e inténtalo de nuevo.',
    };
  }

  @override
  Future<void> close() async {
    await _suscripcion?.cancel();
    await super.close();
  }
}
