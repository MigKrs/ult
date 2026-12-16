# Diseño técnico · Salud Digital

## Arquitectura

Organización por funcionalidad y capas: `domain` contiene modelos y contratos Dart; `data` convierte DTO y se comunica con Firebase o memoria; `presentation` contiene BLoC y pantallas. Las páginas consumen estados y eventos. El tablero calcula el resumen en dominio con listas ya cargadas.

## Datos

- `usuarios/{uid}/citas/{citaId}`: especialidad, fecha/hora (`Timestamp`), nota opcional, estado y marcas de auditoría.
- `usuarios/{uid}/medicamentos/{medicamentoId}`: nombre, dosis indicada por el usuario, próxima toma, frecuencia registrada, activo y marcas de auditoría.
- Crear asigna `creadoEn` y `actualizadoEn` mediante `serverTimestamp`; actualizar mantiene `creadoEn`.
- Las reglas verifican propietario, estructura, tipos, rangos y denegación por defecto.

## Sesión y rutas

`SesionBloc` escucha `authStateChanges`. `RouterRefresh` notifica a GoRouter cuando cambia el estado. El redirect mantiene `/` mientras verifica, envía sesiones sin usuario a `/acceso` y dirige `/` o `/acceso` al tablero cuando hay sesión. Las cuatro vistas privadas están en un `ShellRoute`; cerrar sesión solo despacha `CerrarSesion`.

## BLoC y actualizaciones

`CitasBloc` y `MedicamentosBloc` se suscriben a `snapshots()`. Los eventos internos `CitasCambiaron` y `MedicamentosCambiaron` convierten emisiones del repositorio en estados para la UI. En contingencia, repositorios en memoria permiten recorrer el flujo sin persistencia.

## Límites

Los datos de demostración no son persistentes. La aplicación no diagnostica, prescribe ni recomienda cambios de dosis y no debe recibir datos reales de salud durante la EPL.
