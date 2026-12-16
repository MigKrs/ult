import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/validadores.dart';
import 'sesion_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _registro = false;
  bool _oculta = true;

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Salud Digital')),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _registro ? 'Crear una cuenta' : 'Ingresar',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Organiza tus citas y horarios de medicamentos. Esta app no reemplaza las indicaciones de profesionales de salud.',
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _correo,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    decoration: const InputDecoration(
                      labelText: 'Correo electrónico',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    validator: Validadores.correo,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _clave,
                    obscureText: _oculta,
                    autofillHints: [
                      _registro
                          ? AutofillHints.newPassword
                          : AutofillHints.password,
                    ],
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        tooltip: _oculta
                            ? 'Mostrar contraseña'
                            : 'Ocultar contraseña',
                        onPressed: () => setState(() => _oculta = !_oculta),
                        icon: Icon(
                          _oculta ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),
                    ),
                    validator: Validadores.contrasena,
                  ),
                  const SizedBox(height: 20),
                  BlocConsumer<SesionBloc, SesionEstado>(
                    listener: (context, estado) {
                      if (estado case SesionError(:final mensaje)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(mensaje),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    builder: (context, estado) {
                      final cargando =
                          estado is SesionIniciando ||
                          estado is SesionRegistrando;
                      return FilledButton.icon(
                        onPressed: cargando ? null : _enviar,
                        icon: cargando
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.login),
                        label: Text(
                          cargando
                              ? 'Un momento…'
                              : _registro
                              ? 'Crear cuenta'
                              : 'Ingresar',
                        ),
                      );
                    },
                  ),
                  TextButton(
                    onPressed: () => setState(() => _registro = !_registro),
                    child: Text(
                      _registro ? 'Ya tengo una cuenta' : 'Crear una cuenta',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  void _enviar() {
    if (!_form.currentState!.validate()) return;
    final bloc = context.read<SesionBloc>();
    if (_registro) {
      bloc.add(RegistrarUsuario(_correo.text.trim(), _clave.text));
    } else {
      bloc.add(IniciarSesion(_correo.text.trim(), _clave.text));
    }
  }
}
