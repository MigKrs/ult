enum EstadoCita { programada, completada }

class Cita {
  const Cita({
    required this.id,
    required this.especialidad,
    required this.fechaHora,
    this.nota,
    this.estado = EstadoCita.programada,
    this.creadoEn,
  });

  final String id;
  final String especialidad;
  final DateTime fechaHora;
  final String? nota;
  final EstadoCita estado;
  final DateTime? creadoEn;
}
