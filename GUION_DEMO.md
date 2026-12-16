# Guion de demostración y sustentación · EPL Unidad III

**Duración:** 2–3 minutos de demo + 2–3 preguntas.  
**Regla de oro:** muestra lo que funciona y explica **por qué** está construido
así; no leas código línea por línea.

## 1. Antes de la demo (1 minuto)

- [ ] Emulador/dispositivo encendido, app instalada y sesión cerrada.
- [ ] Usuario de prueba creado (correo ficticio) o listo para registrarse.
- [ ] Datos de ejemplo: 1 cita futura, 1 cita pasada, 1 medicamento activo.
- [ ] `flutter test` y `flutter analyze` ya ejecutados; salida guardada.
- [ ] `REGISTRO_IA.md` y `DECLARACION_IA.md` abiertos por si se piden.
- [ ] Cerrar notificaciones u otras apps para que no interrumpan la grabación.

## 2. Guion de 2–3 minutos

| Tiempo | Qué muestras | Qué dices |
|---|---|---|
| 0:00–0:20 | Pantalla de acceso y registro. | «Es una agenda para el adulto mayor; el acceso usa Firebase Auth con correo y contraseña. Los errores se muestran con lenguaje claro.» |
| 0:20–0:45 | Login correcto → `/tablero`. | «El `redirect` de GoRouter lee el estado de `SesionBloc`; al autenticarse, `/acceso` redirige al tablero.» |
| 0:45–1:10 | Abrir `/perfil` sin sesión o cerrar sesión. | «Sin sesión, las rutas protegidas no se muestran. El logout solo despacha el evento; `refreshListenable` reevalúa el redirect y vuelve al acceso.» |
| 1:10–1:45 | Crear una cita; verla aparecer; editarla; eliminarla con confirmación. | «El BLoC escucha el stream de Firestore; la lista se actualiza sin recargar. La UI solo representa estados de carga, vacío, error y datos.» |
| 1:45–2:10 | Crear/editar un medicamento y mostrar el tablero. | «El tablero calcula la próxima cita programada y el próximo medicamento activo; no guarda un documento propio.» |
| 2:10–2:30 | Reglas de Firestore y `flutter test` en verde. | «Las reglas comparan el `uid` de la ruta con `request.auth.uid` y validan campos; las pruebas corren sin Firebase con repositorios falsos.» |
| 2:30–3:00 | Cierre. | «Usé IA para planificar, implementar y revisar; verifiqué cada incremento y corregí [un error concreto]. Lo que sigue son las notificaciones locales de la Guía 11.» |

> Si algo falla durante la demo: no reinicies todo ni te disculpes en exceso.
> Explica qué debería pasar, muestra la prueba o el código relevante y continúa.
> La evaluación valora la comprensión, no la suerte.

## 3. Preguntas frecuentes de sustentación

Prepara respuestas breves (30–45 segundos) con **qué hiciste, por qué y cómo lo
verificaste**.

1. ¿Por qué el modelo usa subcolecciones `usuarios/{uid}/...` y no una colección
   global con un campo `propietarioId`?
2. ¿Cómo se protege una cita de otro usuario? Muestra la regla.
3. ¿Qué diferencia hay entre `CargarCitas` y `CitasCambiaron`? ¿Por qué el
   stream es la fuente de verdad?
4. ¿Dónde vive el `Timestamp` y por qué el dominio no importa Firestore?
5. ¿Por qué el logout no usa `context.go`?
6. ¿Qué pasaría si `refreshListenable` no estuviera conectado?
7. ¿Cómo se actualiza la lista cuando otro dispositivo crea una cita?
8. ¿Cómo se calcula la próxima cita y el próximo medicamento? ¿Qué casos
   límite consideraste?
9. ¿Qué estados muestra la pantalla de citas? ¿Cómo se ve el estado vacío?
10. ¿Cómo verificaste la accesibilidad? Menciona al menos dos pruebas.
11. ¿Qué hiciste con la IA y qué decidiste tú? Muestra una entrada del registro.
12. ¿Qué error de la IA detectaste y cómo lo corregiste?
13. ¿Qué limitaciones tiene tu solución? ¿Qué dejarías para la Guía 11?
14. ¿La app puede recomendar dosis o diagnósticos? ¿Por qué?
15. ¿Qué harías con 30 minutos más?

## 4. Cómo responder si no sabes

- No inventes. Di: «No lo verifiqué; lo que veo en el código es… y lo
  comprobaría con…».
- Muestra el archivo o la prueba concreta.
- Distingue lo que **funciona**, lo que **no probaste** y lo que **harías
  distinto**.
- Si detectas un error durante la pregunta, reconócelo; es parte del aprendizaje.
