import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/medicamento.dart';

class MedicamentoDto {
  const MedicamentoDto(this.medicamento);
  final Medicamento medicamento;
  factory MedicamentoDto.desde(Map<String, dynamic> mapa, String id) =>
      MedicamentoDto(
        Medicamento(
          id: id,
          nombre: mapa['nombre'] as String,
          dosis: mapa['dosis'] as String,
          proximaToma: (mapa['proximaToma'] as Timestamp).toDate(),
          frecuenciaHoras: mapa['frecuenciaHoras'] as int,
          activo: mapa['activo'] as bool,
          creadoEn: (mapa['creadoEn'] as Timestamp?)?.toDate(),
        ),
      );
  Map<String, Object?> aMapa({bool crear = false}) => {
    'nombre': medicamento.nombre,
    'dosis': medicamento.dosis,
    'proximaToma': Timestamp.fromDate(medicamento.proximaToma),
    'frecuenciaHoras': medicamento.frecuenciaHoras,
    'activo': medicamento.activo,
    'actualizadoEn': FieldValue.serverTimestamp(),
    if (crear) 'creadoEn': FieldValue.serverTimestamp(),
  };
}
