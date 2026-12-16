import 'cita.dart';

abstract interface class CitasRepository {
  Stream<List<Cita>> observar();
  Future<void> guardar(Cita cita);
  Future<void> eliminar(String id);
}
