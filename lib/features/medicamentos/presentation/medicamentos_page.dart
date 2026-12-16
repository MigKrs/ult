import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/fechas.dart';
import '../domain/medicamento.dart';
import 'medicamentos_bloc.dart';

class MedicamentosPage extends StatelessWidget {
  const MedicamentosPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mis medicamentos')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => _formulario(context),
      icon: const Icon(Icons.add),
      label: const Text('Agregar medicamento'),
    ),
    body: BlocBuilder<MedicamentosBloc, MedicamentosEstado>(
      builder: (context, estado) => switch (estado) {
        MedicamentosCargando() || MedicamentosInicial() => const Center(
          child: CircularProgressIndicator(
            semanticsLabel: 'Cargando medicamentos',
          ),
        ),
        MedicamentosError(:final mensaje) => _estado(
          mensaje,
          Icons.cloud_off_outlined,
        ),
        MedicamentosCargados(:final items) when items.isEmpty => _estado(
          'Todavía no tienes medicamentos registrados.',
          Icons.medication_outlined,
        ),
        MedicamentosCargados(:final items) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: items
              .map(
                (m) => Card(
                  child: ListTile(
                    isThreeLine: true,
                    leading: Icon(
                      m.activo
                          ? Icons.medication_outlined
                          : Icons.pause_circle_outline,
                    ),
                    title: Text(m.nombre),
                    subtitle: Text(
                      'Dosis registrada: ${m.dosis}\nPróxima toma: ${formatearFechaHora(m.proximaToma)}\nCada ${m.frecuenciaHoras} horas · ${m.activo ? 'Activo' : 'Pausado'}',
                    ),
                    trailing: _acciones(context, m),
                  ),
                ),
              )
              .toList(),
        ),
      },
    ),
  );
  static Widget _estado(String texto, IconData icono) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 48),
          const SizedBox(height: 12),
          Text(texto, textAlign: TextAlign.center),
        ],
      ),
    ),
  );
  static Widget _acciones(BuildContext context, Medicamento m) => Wrap(
    children: [
      IconButton(
        tooltip: 'Editar medicamento',
        onPressed: () => _formulario(context, m),
        icon: const Icon(Icons.edit_outlined),
      ),
      IconButton(
        tooltip: 'Eliminar medicamento',
        onPressed: () => _confirmar(context, m),
        icon: const Icon(Icons.delete_outline),
      ),
    ],
  );
  static Future<void> _confirmar(BuildContext context, Medicamento m) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar medicamento'),
        content: Text('¿Quieres quitar ${m.nombre} de tu lista?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<MedicamentosBloc>().add(EliminarMedicamento(m.id));
    }
  }

  static Future<void> _formulario(
    BuildContext context, [
    Medicamento? actual,
  ]) async {
    final form = GlobalKey<FormState>();
    final nombre = TextEditingController(text: actual?.nombre);
    final dosis = TextEditingController(text: actual?.dosis);
    var fecha =
        actual?.proximaToma ?? DateTime.now().add(const Duration(hours: 1));
    var frecuencia = actual?.frecuenciaHoras ?? 8;
    var activo = actual?.activo ?? true;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => AlertDialog(
          title: Text(
            actual == null ? 'Nuevo medicamento' : 'Editar medicamento',
          ),
          content: SizedBox(
            width: 460,
            child: SingleChildScrollView(
              child: Form(
                key: form,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nombre,
                      maxLength: 80,
                      decoration: const InputDecoration(labelText: 'Nombre'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Escribe el nombre.'
                          : null,
                    ),
                    TextFormField(
                      controller: dosis,
                      maxLength: 40,
                      decoration: const InputDecoration(
                        labelText: 'Dosis indicada por tu profesional de salud',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Registra la dosis indicada.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final dia = await showDatePicker(
                          context: ctx,
                          initialDate: fecha,
                          firstDate: DateTime.now().subtract(
                            const Duration(days: 365),
                          ),
                          lastDate: DateTime.now().add(
                            const Duration(days: 3650),
                          ),
                        );
                        if (dia == null || !ctx.mounted) return;
                        final hora = await showTimePicker(
                          context: ctx,
                          initialTime: TimeOfDay.fromDateTime(fecha),
                        );
                        if (hora != null) {
                          setModal(
                            () => fecha = DateTime(
                              dia.year,
                              dia.month,
                              dia.day,
                              hora.hour,
                              hora.minute,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.schedule),
                      label: Text('Próxima toma: ${formatearFechaHora(fecha)}'),
                    ),
                    DropdownButtonFormField<int>(
                      initialValue: frecuencia,
                      decoration: const InputDecoration(
                        labelText: 'Frecuencia registrada',
                      ),
                      items: const [
                        DropdownMenuItem(value: 8, child: Text('Cada 8 horas')),
                        DropdownMenuItem(
                          value: 12,
                          child: Text('Cada 12 horas'),
                        ),
                        DropdownMenuItem(
                          value: 24,
                          child: Text('Cada 24 horas'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) frecuencia = v;
                      },
                    ),
                    SwitchListTile(
                      title: const Text('Medicamento activo'),
                      value: activo,
                      onChanged: (v) => setModal(() => activo = v),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (!form.currentState!.validate()) return;
                final m = Medicamento(
                  id: actual?.id ?? '',
                  nombre: nombre.text.trim(),
                  dosis: dosis.text.trim(),
                  proximaToma: fecha,
                  frecuenciaHoras: frecuencia,
                  activo: activo,
                  creadoEn: actual?.creadoEn,
                );
                context.read<MedicamentosBloc>().add(
                  actual == null
                      ? CrearMedicamento(m)
                      : ActualizarMedicamento(m),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
    nombre.dispose();
    dosis.dispose();
  }
}
