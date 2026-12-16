import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:salud_digital_epl/app.dart';
import 'package:salud_digital_epl/core/pages/pagina_error.dart';

GoRouter _routerDe(WidgetTester tester) =>
    tester.widget<MaterialApp>(find.byType(MaterialApp)).routerConfig!
        as GoRouter;

Future<void> _estabilizar(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  testWidgets('sin Firebase muestra acceso y protege las rutas', (
    tester,
  ) async {
    await tester.pumpWidget(const AppSalud());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    expect(find.text('Ingresar'), findsWidgets);
    expect(find.text('Correo electrónico'), findsOneWidget);
    expect(find.textContaining('Organiza tus citas'), findsOneWidget);

    final router = _routerDe(tester);
    router.go('/citas');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    expect(router.routeInformationProvider.value.uri.path, '/acceso');
    expect(find.text('Ingresar'), findsWidgets);
  });

  testWidgets('registro local abre el tablero y logout vuelve al acceso', (
    tester,
  ) async {
    await tester.pumpWidget(const AppSalud());
    await _estabilizar(tester);
    await tester.tap(find.text('Crear una cuenta'));
    await _estabilizar(tester);
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@ejemplo.pe');
    await tester.enterText(find.byType(TextFormField).at(1), 'demo1234');
    await tester.pump();
    await tester.ensureVisible(find.text('Crear cuenta'));
    await tester.tap(find.text('Crear cuenta'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.text('Tu resumen'), findsOneWidget);

    await tester.tap(find.text('Perfil'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await tester.tap(find.text('Cerrar sesión'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Ingresar'), findsWidgets);
  });

  testWidgets('una ruta desconocida muestra la página de error', (
    tester,
  ) async {
    await tester.pumpWidget(const AppSalud());
    await _estabilizar(tester);
    final router = _routerDe(tester);
    router.go('/ruta-que-no-existe');
    await _estabilizar(tester);
    expect(find.byType(PaginaError), findsOneWidget);
    expect(find.text('Página no encontrada'), findsOneWidget);
  });
}
