# Salud Digital · EPL Unidad III

Aplicación Flutter para organizar citas médicas y horarios de medicamentos con una interfaz accesible. Usa solo datos ficticios; no diagnostica, prescribe ni modifica dosis.

## Estado

Incluye autenticación por correo/contraseña con Firebase Auth, rutas protegidas, CRUD de citas y medicamentos con BLoC/Firestore, tablero calculado, reglas de seguridad y modo de demostración en memoria.

Verificado en Android: `flutter build apk --debug` y ejecución en emulador con el log `Firebase conectado: salud-digital-7aed7`. Para iniciar sesión y guardar datos, configura Auth por correo/contraseña y publica `firestore.rules` en el proyecto Firebase correspondiente. Pruebas de CRUD real contra Firestore y accesibilidad manual siguen pendientes.

## Ejecutar

1. Instala Flutter compatible con `pubspec.yaml` y ejecuta `flutter pub get`.
2. Coloca el `google-services.json` del proyecto en `android/app/google-services.json` (no lo subas a Git).
3. En Firebase habilita Authentication por correo/contraseña y Cloud Firestore; publica las reglas locales con Firebase CLI o Console.
4. Ejecuta `flutter analyze`, `flutter test` y `flutter run` con un emulador Android autorizado.

Sin configuración nativa, la app usa datos de demostración en memoria; ese modo no persiste al cerrar la aplicación.

## Arquitectura y datos

`lib/features/` separa auth, citas, medicamentos, tablero y perfil en dominio, datos y presentación. Los datos se guardan en `usuarios/{uid}/citas/{citaId}` y `usuarios/{uid}/medicamentos/{medicamentoId}`. Los DTO convierten fechas a `Timestamp` y las reglas validan propietario, estructura y valores.

Rutas: `/`, `/acceso`, `/tablero`, `/citas`, `/medicamentos`, `/perfil`; GoRouter protege las rutas privadas y redirige según la sesión.

## Documentación

Plan y diseño: `docs/PLAN.md`, `docs/DISENO.md`; decisión técnica: `docs/adr/ADR-001-arquitectura.md`; evidencia: `docs/evidencias/`; guía: `AGENTS.md`; registro/declaración IA: `REGISTRO_IA.md`, `DECLARACION_IA.md`; demo: `GUION_DEMO.md`.
