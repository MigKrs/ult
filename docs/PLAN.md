# Plan de trabajo · Salud Digital

## Alcance y prioridad

Implementar R1–R9 de la consigna sobre el kit oficial. Prioridad: acceso, rutas protegidas, citas, medicamentos, tablero, accesibilidad, pruebas, reglas y documentación. Se excluyen notificaciones, IA dentro de la app, publicación, iOS y recomendaciones clínicas. La app solo organiza datos ficticios que registra el usuario.

## Backlog y checkpoints

| Bloque | Requisitos | Resultado verificable | Estado |
|---|---|---|---|
| B0–B1 | R9 | Contexto, plan y diseño | Plan y diseño creados |
| B2 | R1 | Auth por correo, sesión y mensajes claros | Implementado; inicialización de Firebase confirmada en emulador; falta probar registro/login/logout |
| B3 | R2 | GoRouter, refresh, shell y logout por evento | Implementado |
| B4 | R4 | CRUD de citas por stream y BLoC | Implementado |
| B5 | R5–R6 | CRUD de medicamentos y cálculo del tablero | Implementado |
| B6 | R7–R8 | Formularios escalables, semántica y pruebas sin Firebase | Implementado; falta recorrido con TalkBack y texto al 200 % |
| B6 | R3 | Datos por uid, DTO y reglas | Implementado; archivo de reglas publicado en Console según captura; falta probar permisos con operaciones reales o Emulator |
| B7 | R9 | README, ADR, bitácora, declaración y guion | Documentado; estudiante debe completar identidad, firma y evidencia real |

## Riesgos

1. El `google-services.json` no se versiona; en esta copia local Firebase se inicializó en Android. Auth y operaciones Firestore aún requieren recorrido manual.
2. Sin emulador de reglas no se han ejecutado casos de propietario e invalidez.
3. El SDK local (Flutter 3.47.5/Dart 3.13.4) es posterior al del kit (3.41.1/3.11.0).
4. Las suscripciones Firestore se crean dentro del ShellRoute por uid; falta verificar cambio de cuenta en Android.
5. La cuenta local de contingencia no persiste y no reproduce credenciales Firebase.
6. Texto ampliado y TalkBack requieren una prueba manual en Android.
7. Los campos de identidad y la firma son datos del estudiante y no se completan por inferencia.

## Verificación

Ejecutar `flutter analyze`, `flutter test`, pruebas manuales en Android y reglas en Firebase Emulator si el docente habilita ese entorno. Registrar las salidas reales en `docs/evidencias/`. No se declaran pasadas pruebas manuales o de Firebase sin ejecutarlas.

## Recorte si el tiempo aprieta

Conservar app compilable y R1, R2, CRUD de citas, CRUD de medicamentos y tablero. Documentar limitaciones de Firebase, accesibilidad y reglas. No inventar capturas, cuentas ni resultados.


