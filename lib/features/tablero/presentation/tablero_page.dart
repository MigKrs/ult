import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/fechas.dart';
import '../../citas/presentation/citas_bloc.dart';
import '../../medicamentos/presentation/medicamentos_bloc.dart';
import '../domain/resumen_tablero.dart';

class TableroPage extends StatelessWidget {
  const TableroPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Salud Digital')),
    body: Builder(
      builder: (context) {
        final citasEstado = context.watch<CitasBloc>().state;
        final medicamentosEstado = context.watch<MedicamentosBloc>().state;
        if (citasEstado is CitasError) return _mensaje(citasEstado.mensaje);
        if (medicamentosEstado is MedicamentosError) {
          return _mensaje(medicamentosEstado.mensaje);
        }
        if (citasEstado is! CitasCargadas ||
            medicamentosEstado is! MedicamentosCargados) {
          return const Center(
            child: CircularProgressIndicator(
              semanticsLabel: 'Preparando el tablero',
            ),
          );
        }
        final resumen = ResumenTablero.calcular(
          citas: citasEstado.items,
          medicamentos: medicamentosEstado.items,
        );
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Tu resumen',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Información que registraste para organizar tu autocuidado.',
            ),
            const SizedBox(height: 20),
            _tarjeta(
              context,
              Icons.event_available_outlined,
              'Próxima cita',
              resumen.proximaCita == null
                  ? 'No tienes citas futuras programadas.'
                  : '${resumen.proximaCita!.especialidad}\n${formatearFechaHora(resumen.proximaCita!.fechaHora)}',
            ),
            const SizedBox(height: 12),
            _tarjeta(
              context,
              Icons.medication_outlined,
              'Próximo medicamento activo',
              resumen.proximoMedicamento == null
                  ? 'No hay tomas activas futuras registradas.'
                  : '${resumen.proximoMedicamento!.nombre} · ${resumen.proximoMedicamento!.dosis}\n${formatearFechaHora(resumen.proximoMedicamento!.proximaToma)}',
            ),
            const SizedBox(height: 20),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'La app organiza la información que registras. No diagnostica ni recomienda tratamientos o dosis; sigue siempre la indicación de tu profesional de salud.',
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
  static Widget _mensaje(String texto) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(texto, textAlign: TextAlign.center),
    ),
  );
  static Widget _tarjeta(
    BuildContext context,
    IconData icono,
    String titulo,
    String texto,
  ) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icono, size: 32, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(texto, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
