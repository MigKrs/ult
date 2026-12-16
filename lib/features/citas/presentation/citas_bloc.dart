import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/cita.dart';
import '../domain/citas_repository.dart';

sealed class CitasEvento {
  const CitasEvento();
}

final class CargarCitas extends CitasEvento {
  const CargarCitas();
}

final class CitasCambiaron extends CitasEvento {
  const CitasCambiaron(this.citas);
  final List<Cita> citas;
}

final class CitasFallaron extends CitasEvento {
  const CitasFallaron(this.mensaje);
  final String mensaje;
}

final class CrearCita extends CitasEvento {
  const CrearCita(this.cita);
  final Cita cita;
}

final class ActualizarCita extends CitasEvento {
  const ActualizarCita(this.cita);
  final Cita cita;
}

final class EliminarCita extends CitasEvento {
  const EliminarCita(this.id);
  final String id;
}

sealed class CitasEstado {
  const CitasEstado();
}

final class CitasInicial extends CitasEstado {
  const CitasInicial();
}

final class CitasCargando extends CitasEstado {
  const CitasCargando();
}

final class CitasCargadas extends CitasEstado {
  const CitasCargadas(this.items);
  final List<Cita> items;
}

final class CitasError extends CitasEstado {
  const CitasError(this.mensaje);
  final String mensaje;
}

class CitasBloc extends Bloc<CitasEvento, CitasEstado> {
  CitasBloc(this._repositorio) : super(const CitasInicial()) {
    on<CargarCitas>((_, emit) {
      emit(const CitasCargando());
      _suscripcion?.cancel();
      _suscripcion = _repositorio.observar().listen(
        (items) => add(CitasCambiaron(items)),
        onError: (Object error) => add(
          const CitasFallaron(
            'No se pudieron cargar las citas. Revisa tu conexión.',
          ),
        ),
      );
    });
    on<CitasCambiaron>((event, emit) => emit(CitasCargadas(event.citas)));
    on<CitasFallaron>((event, emit) => emit(CitasError(event.mensaje)));
    on<CrearCita>((event, emit) async => _guardar(event.cita, emit));
    on<ActualizarCita>((event, emit) async => _guardar(event.cita, emit));
    on<EliminarCita>((event, emit) async {
      try {
        await _repositorio.eliminar(event.id);
      } catch (_) {
        emit(
          const CitasError('No se pudo eliminar la cita. Inténtalo de nuevo.'),
        );
      }
    });
  }
  final CitasRepository _repositorio;
  StreamSubscription<List<Cita>>? _suscripcion;
  Future<void> _guardar(Cita cita, Emitter<CitasEstado> emit) async {
    try {
      await _repositorio.guardar(cita);
    } catch (_) {
      emit(const CitasError('No se pudo guardar la cita. Revisa tu conexión.'));
    }
  }

  @override
  Future<void> close() async {
    await _suscripcion?.cancel();
    await super.close();
  }
}
