import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/fechas.dart';
import '../domain/cita.dart';
import 'citas_bloc.dart';

class CitasPage extends StatelessWidget {
  const CitasPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mis citas')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => _formulario(context),
      icon: const Icon(Icons.add),
      label: const Text('Agregar cita'),
    ),
    body: BlocBuilder<CitasBloc, CitasEstado>(
      builder: (context, estado) => switch (estado) {
        CitasCargando() || CitasInicial() => const Center(
          child: CircularProgressIndicator(semanticsLabel: 'Cargando citas'),
        ),
        CitasError(:final mensaje) => _estado(
          mensaje,
          Icons.cloud_off_outlined,
        ),
        CitasCargadas(:final items) when items.isEmpty => _estado(
          'Todavía no tienes citas. Agrega una para organizarte.',
          Icons.event_available_outlined,
        ),
        CitasCargadas(:final items) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: items
              .map(
                (c) => Card(
                  child: ListTile(
                    isThreeLine: c.nota?.isNotEmpty ?? false,
                    leading: const CircleAvatar(
                      child: Icon(Icons.medical_services_outlined),
                    ),
                    title: Text(c.especialidad),
                    subtitle: Text(
                      '${formatearFechaHora(c.fechaHora)}\n${c.estado == EstadoCita.programada ? 'Programada' : 'Completada'}${c.nota?.isNotEmpty == true ? '\n${c.nota}' : ''}',
                    ),
                    trailing: _acciones(context, c),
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
  static Widget _acciones(BuildContext context, Cita cita) => Wrap(
    spacing: 0,
    children: [
      IconButton(
        tooltip: 'Editar cita',
        onPressed: () => _formulario(context, cita),
        icon: const Icon(Icons.edit_outlined),
      ),
      IconButton(
        tooltip: 'Eliminar cita',
        onPressed: () => _confirmar(context, cita),
        icon: const Icon(Icons.delete_outline),
      ),
    ],
  );
  static Future<void> _confirmar(BuildContext context, Cita cita) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar cita'),
        content: Text('¿Quieres eliminar la cita de ${cita.especialidad}?'),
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
      context.read<CitasBloc>().add(EliminarCita(cita.id));
    }
  }

  static Future<void> _formulario(BuildContext context, [Cita? actual]) async {
    final form = GlobalKey<FormState>();
    final especialidad = TextEditingController(text: actual?.especialidad);
    final nota = TextEditingController(text: actual?.nota);
    var fecha =
        actual?.fechaHora ?? DateTime.now().add(const Duration(days: 1));
    var estado = actual?.estado ?? EstadoCita.programada;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => AlertDialog(
          title: Text(actual == null ? 'Nueva cita' : 'Editar cita'),
          content: SizedBox(
            width: 460,
            child: SingleChildScrollView(
              child: Form(
                key: form,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: especialidad,
                      maxLength: 80,
                      decoration: const InputDecoration(
                        labelText: 'Especialidad',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Escribe la especialidad.'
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
                      icon: const Icon(Icons.calendar_month),
                      label: Text(formatearFechaHora(fecha)),
                    ),
                    TextFormField(
                      controller: nota,
                      maxLength: 240,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Nota (opcional)',
                      ),
                    ),
                    DropdownButtonFormField<EstadoCita>(
                      initialValue: estado,
                      decoration: const InputDecoration(labelText: 'Estado'),
                      items: const [
                        DropdownMenuItem(
                          value: EstadoCita.programada,
                          child: Text('Programada'),
                        ),
                        DropdownMenuItem(
                          value: EstadoCita.completada,
                          child: Text('Completada'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) estado = v;
                      },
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
                final cita = Cita(
                  id: actual?.id ?? '',
                  especialidad: especialidad.text.trim(),
                  fechaHora: fecha,
                  nota: nota.text.trim().isEmpty ? null : nota.text.trim(),
                  estado: estado,
                  creadoEn: actual?.creadoEn,
                );
                context.read<CitasBloc>().add(
                  actual == null ? CrearCita(cita) : ActualizarCita(cita),
                );
                Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
    especialidad.dispose();
    nota.dispose();
  }
}
