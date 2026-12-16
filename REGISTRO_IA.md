# Registro de uso de IA · EPL Unidad III

**Estudiante:** `[COMPLETAR: apellidos y nombres]`  
**Fecha:** 17/12/2026  
**Herramienta principal:** ChatGPT (Codex en el espacio de trabajo)  
**Herramienta de revisión:** `[COMPLETAR si se usa otra]`  
**Enlace/capturas de conversación:** `[COMPLETAR según el medio de entrega]`

> Este registro resume el trabajo realizado en esta conversación. Completa la hora de inicio real y conserva el enlace o capturas que te solicite el curso. No presentes esta bitácora como una práctica independiente del trabajo que describe.

## Bitácora

| # | Bloque / prompt | Qué pedí | Resultado | Verificación / decisión |
|---|---|---|---|---|
| 1 | B0 · P0 | Leer consigna, guía, rúbrica, plantillas y contexto del kit antes de editar | Brecha de requisitos y riesgos documentados | Se contrastó el texto extraído de todos los DOCX y las plantillas con el kit; aceptado |
| 2 | B0 · P1 | Priorizar R1–R9 y planificar el trabajo | `docs/PLAN.md` | Comparado con prioridades y entregables de la consigna; aceptado con limitaciones explícitas |
| 3 | B1 · P2 | Diseñar capas, modelo, rutas y BLoC | `docs/DISENO.md`, `docs/adr/ADR-001-arquitectura.md` | Contraste con `AGENTS.md`, `pubspec.yaml` y `pubspec.lock`; aceptado |
| 4 | B1 · P3 | Revisar decisiones y restricciones | Se detectó la necesidad de esperar autenticación antes de abrir datos del usuario | Revisado el ensamblaje y aplicado en el ciclo de sesión; revisar cambio de usuario en Android |
| 5 | B2 · P5–P6 | Implementar autenticación, sesión, validación y pantalla de acceso | `features/auth/` | `flutter analyze`; error inicial de sintaxis/tipo corregido |
| 6 | B3 · P7 | Implementar redirección, refresco de router, shell y perfil | `app_router.dart`, `router_refresh.dart`, `home_shell.dart`, `perfil_page.dart` | `flutter analyze` sin observaciones |
| 7 | B4 · P8–P9 | Implementar modelo, DTO, repositorio, BLoC y UI de citas | `features/citas/` | `flutter analyze`; se corrigió un evento de error tipado incorrectamente |
| 8 | B5 · P10–P12 | Implementar medicamentos y tablero calculado | `features/medicamentos/`, `features/tablero/` | `flutter analyze` sin observaciones |
| 9 | B6 · P13–P16 | Añadir pruebas, reglas y ejecutar análisis | `test/`, `firestore.rules` | `flutter analyze` limpio y 8 pruebas verdes; reglas sin Firebase Emulator |
| 10 | B7 · P17–P18 | Preparar documentación y guion de demo | README, docs y plantillas | Revisión de campos pendientes; no se inventaron resultados manuales |
| 11 | B6 · rescate de compilación Android | Diagnosticar el aviso de modo demo desde build y emulador | `android/settings.gradle.kts`, `android/app/build.gradle.kts` | Se detectaron metadatos Kotlin 2.4 incompatibles con plugin 2.2.20; se actualizó a 2.4.20 y `compilerOptions`; APK debug compilada y Firebase conectado al ejecutar en emulador |

## Errores y correcciones observados

| Propuesta/error | Cómo se detectó | Corrección |
|---|---|---|
| Pantalla de acceso con paréntesis desbalanceados | `flutter analyze` | Se reescribió la estructura de widgets y se volvió a analizar |
| Error de stream enviado como estado en lugar de evento BLoC | `flutter analyze` | Se añadieron eventos `CitasFallaron` y `MedicamentosFallaron` |
| Listado de tarjetas con paréntesis mal ubicados | `flutter analyze` | Se corrigió el cierre del `Card` antes de convertir a lista |
| Comprobación dinámica de `FirebaseAuthException` | `flutter analyze` | Se reemplazó por comprobación de tipo concreta |
| Plugin Kotlin 2.2.20 no compilaba metadatos 2.4 incluidos por Firebase Auth | `flutter build apk --debug` | Se actualizó Kotlin Gradle Plugin a 2.4.20, se migró a `compilerOptions` y se repitió el build con éxito |

## Verificación cruzada

No se usó una segunda herramienta de IA en esta conversación. La revisión se hizo contra los archivos de instrucciones y el analizador local. El análisis de reglas con emulador y la revisión con una segunda IA quedan pendientes.

## Resumen para la sustentación

- **Decisión técnica:** BLoC escucha streams de repositorios; el tablero deriva el resumen y no guarda duplicados.
- **Qué verificar:** login/logout, CRUD real en Firebase, reglas con propietario A/B, cambios de cuenta, escalado al 200 % y TalkBack.
- **Limitación honesta:** se confirmó inicialización Firebase en Android; no se afirmó que Auth/CRUD reales, Firebase Emulator ni la demo manual hayan sido probados.
