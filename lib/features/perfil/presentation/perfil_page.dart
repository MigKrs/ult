import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/presentation/sesion_bloc.dart';
import '../../../firebase_bootstrap.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, required this.resultadoFirebase});
  final ResultadoFirebase resultadoFirebase;
  @override
  Widget build(BuildContext context) {
    final estado = context.watch<SesionBloc>().state;
    final usuario = estado is SesionConUsuario ? estado.usuario : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 36,
            child: Icon(Icons.person_outline, size: 40),
          ),
          const SizedBox(height: 16),
          Text(
            usuario?.correo ?? 'Cuenta',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(
                resultadoFirebase.inicializado
                    ? Icons.cloud_done_outlined
                    : Icons.cloud_off_outlined,
              ),
              title: Text(
                resultadoFirebase.inicializado
                    ? 'Firebase conectado'
                    : 'Modo de demostración',
              ),
              subtitle: Text(
                resultadoFirebase.inicializado
                    ? 'Tus datos se guardan en tu espacio privado.'
                    : 'Los cambios solo se conservan mientras la app está abierta.',
              ),
            ),
          ),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Salud Digital ayuda a organizar citas y medicamentos. No reemplaza la orientación ni las indicaciones de profesionales de salud.',
              ),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () =>
                context.read<SesionBloc>().add(const CerrarSesion()),
            icon: const Icon(Icons.logout),
            label: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
  }
}
