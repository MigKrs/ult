import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/medicamento.dart';
import '../domain/medicamentos_repository.dart';

sealed class MedicamentosEvento {
  const MedicamentosEvento();
}

final class CargarMedicamentos extends MedicamentosEvento {
  const CargarMedicamentos();
}

final class MedicamentosCambiaron extends MedicamentosEvento {
  const MedicamentosCambiaron(this.items);
  final List<Medicamento> items;
}

final class MedicamentosFallaron extends MedicamentosEvento {
  const MedicamentosFallaron(this.mensaje);
  final String mensaje;
}

final class CrearMedicamento extends MedicamentosEvento {
  const CrearMedicamento(this.item);
  final Medicamento item;
}

final class ActualizarMedicamento extends MedicamentosEvento {
  const ActualizarMedicamento(this.item);
  final Medicamento item;
}

final class EliminarMedicamento extends MedicamentosEvento {
  const EliminarMedicamento(this.id);
  final String id;
}

sealed class MedicamentosEstado {
  const MedicamentosEstado();
}

final class MedicamentosInicial extends MedicamentosEstado {
  const MedicamentosInicial();
}

final class MedicamentosCargando extends MedicamentosEstado {
  const MedicamentosCargando();
}

final class MedicamentosCargados extends MedicamentosEstado {
  const MedicamentosCargados(this.items);
  final List<Medicamento> items;
}

final class MedicamentosError extends MedicamentosEstado {
  const MedicamentosError(this.mensaje);
  final String mensaje;
}

class MedicamentosBloc extends Bloc<MedicamentosEvento, MedicamentosEstado> {
  MedicamentosBloc(this._repo) : super(const MedicamentosInicial()) {
    on<CargarMedicamentos>((_, emit) {
      emit(const MedicamentosCargando());
      _suscripcion?.cancel();
      _suscripcion = _repo.observar().listen(
        (items) => add(MedicamentosCambiaron(items)),
        onError: (Object _) => add(
          const MedicamentosFallaron(
            'No se pudieron cargar los medicamentos. Revisa tu conexión.',
          ),
        ),
      );
    });
    on<MedicamentosCambiaron>((e, emit) => emit(MedicamentosCargados(e.items)));
    on<MedicamentosFallaron>((e, emit) => emit(MedicamentosError(e.mensaje)));
    on<CrearMedicamento>((e, emit) async => _guardar(e.item, emit));
    on<ActualizarMedicamento>((e, emit) async => _guardar(e.item, emit));
    on<EliminarMedicamento>((e, emit) async {
      try {
        await _repo.eliminar(e.id);
      } catch (_) {
        emit(
          const MedicamentosError('No se pudo eliminar. Inténtalo de nuevo.'),
        );
      }
    });
  }
  final MedicamentosRepository _repo;
  StreamSubscription<List<Medicamento>>? _suscripcion;
  Future<void> _guardar(
    Medicamento item,
    Emitter<MedicamentosEstado> emit,
  ) async {
    try {
      await _repo.guardar(item);
    } catch (_) {
      emit(const MedicamentosError('No se pudo guardar. Revisa tu conexión.'));
    }
  }

  @override
  Future<void> close() async {
    await _suscripcion?.cancel();
    await super.close();
  }
}
