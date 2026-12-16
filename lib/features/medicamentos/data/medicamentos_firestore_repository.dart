import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/medicamento.dart';
import '../domain/medicamentos_repository.dart';
import 'medicamento_dto.dart';

class MedicamentosFirestoreRepository implements MedicamentosRepository {
  MedicamentosFirestoreRepository(this._db, this._uid);
  final FirebaseFirestore _db;
  final String _uid;
  CollectionReference<Map<String, dynamic>> get _coleccion =>
      _db.collection('usuarios').doc(_uid).collection('medicamentos');
  @override
  Stream<List<Medicamento>> observar() => _coleccion.snapshots().map(
    (s) => s.docs
        .map((d) => MedicamentoDto.desde(d.data(), d.id).medicamento)
        .toList(),
  );
  @override
  Future<void> guardar(Medicamento m) async {
    final ref = m.id.isEmpty ? _coleccion.doc() : _coleccion.doc(m.id);
    final datos = MedicamentoDto(m).aMapa(crear: m.id.isEmpty);
    if (m.id.isEmpty) {
      await ref.set(datos);
    } else {
      await ref.update(datos..remove('creadoEn'));
    }
  }

  @override
  Future<void> eliminar(String id) => _coleccion.doc(id).delete();
}

class MedicamentosMemoriaRepository implements MedicamentosRepository {
  final _controlador = StreamController<List<Medicamento>>.broadcast();
  final List<Medicamento> _datos = [];
  @override
  Stream<List<Medicamento>> observar() async* {
    yield List.unmodifiable(_datos);
    yield* _controlador.stream;
  }

  void _emitir() => _controlador.add(List.unmodifiable(_datos));
  @override
  Future<void> guardar(Medicamento m) async {
    final i = _datos.indexWhere((x) => x.id == m.id);
    final guardado = Medicamento(
      id: m.id.isEmpty
          ? DateTime.now().microsecondsSinceEpoch.toString()
          : m.id,
      nombre: m.nombre,
      dosis: m.dosis,
      proximaToma: m.proximaToma,
      frecuenciaHoras: m.frecuenciaHoras,
      activo: m.activo,
      creadoEn: m.creadoEn,
    );
    if (i >= 0) {
      _datos[i] = guardado;
    } else {
      _datos.add(guardado);
    }
    _emitir();
  }

  @override
  Future<void> eliminar(String id) async {
    _datos.removeWhere((m) => m.id == id);
    _emitir();
  }

  Future<void> dispose() => _controlador.close();
}

class MedicamentosFirestoreRepositoryFactory {
  MedicamentosFirestoreRepositoryFactory(this.db);
  final FirebaseFirestore db;
  MedicamentosFirestoreRepository paraUsuario(String uid) =>
      MedicamentosFirestoreRepository(db, uid);
}
