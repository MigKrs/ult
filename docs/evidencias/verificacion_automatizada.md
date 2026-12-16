# Verificacion automatizada

Fecha: 16/12/2026 11:25 America/Lima
Entorno: Flutter 3.47.5, Dart 3.13.4, Windows

flutter analyze: No issues found!
flutter test --reporter compact: All tests passed! (8 pruebas)

Las pruebas automatizadas no inicializan Firebase real. No se verificaron operaciones de CRUD en Firestore, reglas con casos de dos propietarios, TalkBack ni escala a 200 %.

## Prueba Android/Firebase (16/12/2026)

- Emulador: `emulator-5554`, Android 17 (API 37).
- `flutter build apk --debug`: compilación completada; el plugin Google Services generó `google_app_id` y `project_id` desde la configuración Android local.
- `flutter run -d emulator-5554`: instalado y ejecutado; log de arranque: `Firebase conectado: salud-digital-7aed7`.
- Corrección necesaria: Kotlin Gradle Plugin actualizado de 2.2.20 a 2.4.20 y `kotlinOptions.jvmTarget` migrado al DSL `compilerOptions`, porque Firebase Auth incluía metadatos Kotlin 2.4 incompatibles con el compilador anterior.
- Pendiente: probar registro/inicio de sesión y CRUD real contra Firestore. Las reglas remotas se publicaron desde Firebase Console según captura del usuario; los permisos de lectura/escritura aún no se verificaron con operaciones de la app.

