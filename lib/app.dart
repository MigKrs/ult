import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/auth_firebase_repository.dart';
import 'features/auth/data/auth_memoria_repository.dart';
import 'features/auth/presentation/sesion_bloc.dart';
import 'firebase_bootstrap.dart';

class AppSalud extends StatefulWidget {
  const AppSalud({
    super.key,
    this.resultadoFirebase = ResultadoFirebase.noConfigurado,
  });
  final ResultadoFirebase resultadoFirebase;
  @override
  State<AppSalud> createState() => _AppSaludState();
}

class _AppSaludState extends State<AppSalud> {
  late final AuthMemoriaRepository _authMemoria;
  late final SesionBloc _sesionBloc;
  late final AppRouter _router;

  @override
  void initState() {
    super.initState();
    _authMemoria = AuthMemoriaRepository();
    _sesionBloc = SesionBloc(
      widget.resultadoFirebase.inicializado
          ? AuthFirebaseRepository(FirebaseAuth.instance)
          : _authMemoria,
    );
    _router = AppRouter(
      resultadoFirebase: widget.resultadoFirebase,
      sesionBloc: _sesionBloc,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _sesionBloc.close();
    _authMemoria.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: _sesionBloc,
    child: BlocBuilder<SesionBloc, SesionEstado>(
      builder: (context, sesion) => MaterialApp.router(
        title: 'Salud Digital',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.claro,
        darkTheme: AppTheme.oscuro,
        highContrastTheme: AppTheme.altoContrasteClaro,
        highContrastDarkTheme: AppTheme.altoContrasteOscuro,
        themeMode: ThemeMode.system,
        routerConfig: _router.router,
        locale: const Locale('es', 'PE'),
        supportedLocales: const [Locale('es', 'PE')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    ),
  );
}
