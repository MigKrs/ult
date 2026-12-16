import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/cita.dart';

class CitaDto {
  const CitaDto(this.cita);
  final Cita cita;

  factory CitaDto.desde(Map<String, dynamic> mapa, String id) => CitaDto(
    Cita(
      id: id,
      especialidad: mapa['especialidad'] as String,
      fechaHora: (mapa['fechaHora'] as Timestamp).toDate(),
      nota: mapa['nota'] as String?,
      estado: EstadoCita.values.byName(mapa['estado'] as String),
      creadoEn: (mapa['creadoEn'] as Timestamp?)?.toDate(),
    ),
  );

  Map<String, Object?> aMapa({bool crear = false}) => {
    'especialidad': cita.especialidad,
    'fechaHora': Timestamp.fromDate(cita.fechaHora),
    'nota': cita.nota,
    'estado': cita.estado.name,
    'actualizadoEn': FieldValue.serverTimestamp(),
    if (crear) 'creadoEn': FieldValue.serverTimestamp(),
  };
}
