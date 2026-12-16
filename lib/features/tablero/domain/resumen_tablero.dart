import '../../citas/domain/cita.dart';
import '../../medicamentos/domain/medicamento.dart';

class ResumenTablero {
  const ResumenTablero({this.proximaCita, this.proximoMedicamento});
  final Cita? proximaCita;
  final Medicamento? proximoMedicamento;

  factory ResumenTablero.calcular({
    required List<Cita> citas,
    required List<Medicamento> medicamentos,
    DateTime? ahora,
  }) {
    final momento = ahora ?? DateTime.now();
    final candidatas =
        citas
            .where(
              (c) =>
                  c.estado == EstadoCita.programada &&
                  c.fechaHora.isAfter(momento),
            )
            .toList()
          ..sort((a, b) => a.fechaHora.compareTo(b.fechaHora));
    final tomas =
        medicamentos
            .where((m) => m.activo && m.proximaToma.isAfter(momento))
            .toList()
          ..sort((a, b) => a.proximaToma.compareTo(b.proximaToma));
    return ResumenTablero(
      proximaCita: candidatas.firstOrNull,
      proximoMedicamento: tomas.firstOrNull,
    );
  }
}
