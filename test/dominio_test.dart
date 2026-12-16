import 'package:flutter_test/flutter_test.dart';
import 'package:salud_digital_epl/features/citas/domain/cita.dart';
import 'package:salud_digital_epl/features/medicamentos/domain/medicamento.dart';
import 'package:salud_digital_epl/features/tablero/domain/resumen_tablero.dart';

void main() {
  group('ResumenTablero', () {
    final ahora = DateTime(2026, 12, 17, 10);
    test('elige la cita futura programada más cercana', () {
      final citas = [
        Cita(
          id: 'pasada',
          especialidad: 'Oftalmología',
          fechaHora: ahora.subtract(const Duration(hours: 1)),
        ),
        Cita(
          id: 'lejana',
          especialidad: 'Cardiología',
          fechaHora: ahora.add(const Duration(days: 3)),
        ),
        Cita(
          id: 'cercana',
          especialidad: 'Medicina general',
          fechaHora: ahora.add(const Duration(hours: 2)),
        ),
        Cita(
          id: 'hecha',
          especialidad: 'Dermatología',
          fechaHora: ahora.add(const Duration(hours: 1)),
          estado: EstadoCita.completada,
        ),
      ];
      final resumen = ResumenTablero.calcular(
        citas: citas,
        medicamentos: const [],
        ahora: ahora,
      );
      expect(resumen.proximaCita?.id, 'cercana');
    });

    test('omite medicamentos inactivos y pasados', () {
      final medicamentos = [
        Medicamento(
          id: 'pasado',
          nombre: 'Ejemplo',
          dosis: '1 comprimido',
          proximaToma: ahora.subtract(const Duration(minutes: 1)),
          frecuenciaHoras: 8,
        ),
        Medicamento(
          id: 'pausado',
          nombre: 'Ejemplo',
          dosis: '1 comprimido',
          proximaToma: ahora.add(const Duration(minutes: 5)),
          frecuenciaHoras: 8,
          activo: false,
        ),
        Medicamento(
          id: 'siguiente',
          nombre: 'Ejemplo',
          dosis: '1 comprimido',
          proximaToma: ahora.add(const Duration(hours: 4)),
          frecuenciaHoras: 12,
        ),
        Medicamento(
          id: 'primero',
          nombre: 'Ejemplo',
          dosis: '1 comprimido',
          proximaToma: ahora.add(const Duration(hours: 1)),
          frecuenciaHoras: 24,
        ),
      ];
      final resumen = ResumenTablero.calcular(
        citas: const [],
        medicamentos: medicamentos,
        ahora: ahora,
      );
      expect(resumen.proximoMedicamento?.id, 'primero');
    });

    test('devuelve valores vacíos si no hay registros futuros elegibles', () {
      final resumen = ResumenTablero.calcular(
        citas: const [],
        medicamentos: const [],
        ahora: ahora,
      );
      expect(resumen.proximaCita, isNull);
      expect(resumen.proximoMedicamento, isNull);
    });
  });
}
