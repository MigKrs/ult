import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/auth/presentation/sesion_bloc.dart';
import 'features/auth/presentation/splash_page.dart';
import 'features/citas/presentation/citas_page.dart';
import 'features/medicamentos/presentation/medicamentos_page.dart';
import 'features/tablero/presentation/tablero_page.dart';
import 'features/citas/data/citas_firestore_repository.dart';
import 'features/citas/presentation/citas_bloc.dart';
import 'features/medicamentos/data/medicamentos_firestore_repository.dart';
import 'features/medicamentos/presentation/medicamentos_bloc.dart';
import 'features/perfil/presentation/perfil_page.dart';
import 'home_shell.dart';
import 'router_refresh.dart';
import 'core/pages/pagina_error.dart';
import 'firebase_bootstrap.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AppRouter {
  AppRouter({required this.resultadoFirebase, required this.sesionBloc})
    : _refresh = RouterRefresh(sesionBloc);
  final ResultadoFirebase resultadoFirebase;
  final SesionBloc sesionBloc;
  final RouterRefresh _refresh;
  late final GoRouter router = GoRouter(
    initialLocation: '/',
    refreshListenable: _refresh,
    redirect: (context, state) {
      final path = state.uri.path;
      final sesion = sesionBloc.state;
      if (sesion is SesionVerificando ||
          sesion is SesionIniciando ||
          sesion is SesionRegistrando) {
        return path == '/' ? null : '/';
      }
      const rutas = {
        '/',
        '/no-encontrada',
        '/acceso',
        '/tablero',
        '/citas',
        '/medicamentos',
        '/perfil',
      };
      if (!rutas.contains(path)) {
        return '/no-encontrada?origen=${Uri.encodeComponent(path)}';
      }
      final autenticada = sesion is SesionConUsuario;
      if (path == '/no-encontrada') return null;
      if (!autenticada) return path == '/acceso' ? null : '/acceso';
      if (path == '/' || path == '/acceso') return '/tablero';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashPage()),
      GoRoute(
        path: '/no-encontrada',
        builder: (context, state) => PaginaError(
          ubicacion:
              state.uri.queryParameters['origen'] ?? state.uri.toString(),
        ),
      ),
      GoRoute(
        path: '/acceso',
        builder: (_, _) =>
            BlocProvider.value(value: sesionBloc, child: const LoginPage()),
      ),
      ShellRoute(
        builder: (context, state, child) {
          final sesion = sesionBloc.state;
          final usuario = sesion is SesionConUsuario ? sesion.usuario : null;
          final remoto = usuario != null && resultadoFirebase.inicializado;
          final citas = remoto
              ? CitasFirestoreRepository(FirebaseFirestore.instance, usuario.id)
              : CitasMemoriaRepository();
          final medicamentos = remoto
              ? MedicamentosFirestoreRepository(
                  FirebaseFirestore.instance,
                  usuario.id,
                )
              : MedicamentosMemoriaRepository();
          return HomeShell(
            child: MultiBlocProvider(
              key: ValueKey('datos-${usuario?.id ?? 'anonimo'}'),
              providers: [
                BlocProvider(
                  create: (_) => CitasBloc(citas)..add(const CargarCitas()),
                ),
                BlocProvider(
                  create: (_) =>
                      MedicamentosBloc(medicamentos)
                        ..add(const CargarMedicamentos()),
                ),
                BlocProvider.value(value: sesionBloc),
              ],
              child: Builder(
                builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: context.read<CitasBloc>()),
                    BlocProvider.value(value: context.read<MedicamentosBloc>()),
                    BlocProvider.value(value: sesionBloc),
                  ],
                  child: child,
                ),
              ),
            ),
          );
        },
        routes: [
          GoRoute(path: '/tablero', builder: (_, _) => const TableroPage()),
          GoRoute(path: '/citas', builder: (_, _) => const CitasPage()),
          GoRoute(
            path: '/medicamentos',
            builder: (_, _) => const MedicamentosPage(),
          ),
          GoRoute(
            path: '/perfil',
            builder: (context, _) => BlocProvider.value(
              value: context.read<SesionBloc>(),
              child: PerfilPage(resultadoFirebase: resultadoFirebase),
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        PaginaError(ubicacion: state.uri.toString()),
  );
  void dispose() {
    router.dispose();
    _refresh.dispose();
  }
}
