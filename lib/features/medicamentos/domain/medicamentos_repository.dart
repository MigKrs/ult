import 'medicamento.dart';

abstract interface class MedicamentosRepository {
  Stream<List<Medicamento>> observar();
  Future<void> guardar(Medicamento medicamento);
  Future<void> eliminar(String id);
}
