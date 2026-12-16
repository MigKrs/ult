import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/cita.dart';
import '../domain/citas_repository.dart';
import 'cita_dto.dart';

class CitasFirestoreRepository implements CitasRepository {
  CitasFirestoreRepository(this._db, this._uid);
  final FirebaseFirestore _db;
  final String _uid;
  CollectionReference<Map<String, dynamic>> get _coleccion =>
      _db.collection('usuarios').doc(_uid).collection('citas');

  @override
  Stream<List<Cita>> observar() => _coleccion.snapshots().map(
    (snapshot) => snapshot.docs
        .map((doc) => CitaDto.desde(doc.data(), doc.id).cita)
        .toList(),
  );

  @override
  Future<void> guardar(Cita cita) async {
    final referencia = cita.id.isEmpty
        ? _coleccion.doc()
        : _coleccion.doc(cita.id);
    final datos = CitaDto(cita).aMapa(crear: cita.id.isEmpty);
    if (cita.id.isEmpty) {
      await referencia.set(datos);
    } else {
      await referencia.update(datos..remove('creadoEn'));
    }
  }

  @override
  Future<void> eliminar(String id) => _coleccion.doc(id).delete();
}

class CitasMemoriaRepository implements CitasRepository {
  final _controlador = StreamController<List<Cita>>.broadcast();
  final List<Cita> _datos = [];

  @override
  Stream<List<Cita>> observar() async* {
    yield List.unmodifiable(_datos);
    yield* _controlador.stream;
  }

  void _emitir() => _controlador.add(List.unmodifiable(_datos));
  @override
  Future<void> guardar(Cita cita) async {
    final indice = _datos.indexWhere((item) => item.id == cita.id);
    final guardada = Cita(
      id: cita.id.isEmpty
          ? DateTime.now().microsecondsSinceEpoch.toString()
          : cita.id,
      especialidad: cita.especialidad,
      fechaHora: cita.fechaHora,
      nota: cita.nota,
      estado: cita.estado,
      creadoEn: cita.creadoEn,
    );
    if (indice >= 0) {
      _datos[indice] = guardada;
    } else {
      _datos.add(guardada);
    }
    _emitir();
  }

  @override
  Future<void> eliminar(String id) async {
    _datos.removeWhere((item) => item.id == id);
    _emitir();
  }

  Future<void> dispose() => _controlador.close();
}

class CitasFirestoreRepositoryFactory {
  CitasFirestoreRepositoryFactory(this.db);
  final FirebaseFirestore db;
  CitasFirestoreRepository paraUsuario(String uid) =>
      CitasFirestoreRepository(db, uid);
}
