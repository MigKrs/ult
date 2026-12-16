# Checklist de entrega · EPL Unidad III

**Estudiante:** `[Apellidos, Nombres]`  
**Hora de entrega:** `[17:28]`  
**Nombre del archivo:** `EPL_[Apellidos]_[Nombre].zip` (o enlace al repositorio)

Marca cada casilla **solo si puedes mostrar la evidencia**. La lista es la misma
que usa el docente en la revisión.

## 1. Producto

- [ ] La app arranca en Android sin pantallas en blanco ni errores en consola.
- [ ] Puedo registrarme con un correo ficticio y una contraseña de 8+ caracteres.
- [ ] Puedo iniciar sesión, cerrar sesión y la sesión persiste al reiniciar.
- [ ] Sin sesión, `/tablero`, `/citas`, `/medicamentos` y `/perfil` redirigen a
      `/acceso`.
- [ ] Con sesión, `/acceso` redirige a `/tablero`; una ruta desconocida muestra
      un error claro.
- [ ] El logout no usa `context.go` ni `Navigator`; el redirect hace el cambio.
- [ ] Puedo crear, ver en tiempo real, editar y eliminar una cita (con
      confirmación).
- [ ] Puedo crear, ver en tiempo real, editar y eliminar un medicamento.
- [ ] El tablero muestra la próxima cita y el próximo medicamento correctos.
- [ ] Veo estados de carga, vacío y error en las listas.
- [ ] La app se adapta al texto al 200 % sin desbordes.
- [ ] Los botones principales son fáciles de pulsar (48 × 48) y tienen etiqueta
      accesible.

## 2. Código y datos

- [ ] `lib/features/...` sigue la separación dominio/datos/presentación.
- [ ] La UI no importa `cloud_firestore` ni `firebase_auth` (salvo el wiring
      mínimo de la app).
- [ ] Hay al menos un contrato de repositorio y su implementación Firestore.
- [ ] Los DTO usan `Timestamp` y `FieldValue.serverTimestamp()`.
- [ ] El modelo usa `usuarios/{uid}/citas` y `usuarios/{uid}/medicamentos`.
- [ ] `firestore.rules` tiene propietario, validación y denegación por defecto.
- [ ] No hay claves, contraseñas, `google-services.json` real ni datos reales en
      el repositorio.
- [ ] Hay datos ficticios de demostración (si se usan) claramente identificados.

## 3. Verificación

- [ ] `flutter analyze` termina sin observaciones (guardé la salida).
- [ ] `flutter test` termina en verde (guardé la salida).
- [ ] Hay al menos 2 pruebas que corren sin Firebase (dominio/DTO/BLoC/router).
- [ ] Probé el flujo completo en el emulador o dispositivo.
- [ ] Guardé capturas en `docs/evidencias/` (login, lista, formulario, tablero,
      texto 200 %, reglas).
- [ ] Probé al menos una regla en el emulador o documenté los casos.

## 4. Proceso con IA y documentación

- [ ] `AGENTS.md` está actualizado y describe el proyecto y el alcance.
- [ ] `docs/PLAN.md` y `docs/DISENO.md` existen (o están integrados en el
      README).
- [ ] `REGISTRO_IA.md` tiene al menos 8–10 filas con prompts, resultados y
      verificación; incluye al menos un error de IA detectado.
- [ ] `DECLARACION_IA.md` está firmada.
- [ ] El README explica: qué hace la app, cómo ejecutarla, modelo, reglas,
      rutas, pruebas y uso de IA.
- [ ] Hay un ADR breve con la decisión de arquitectura o de modelo.
- [ ] El guion de demo de 2–3 min está listo (o el video grabado).
- [ ] Puedo explicar cualquier archivo importante y responder 3 preguntas.

## 5. Paquete de entrega

- [ ] Carpeta/ZIP con: proyecto, `README.md`, `AGENTS.md`, `firestore.rules`,
      `test/`, `docs/evidencias/`, `REGISTRO_IA.md`, `DECLARACION_IA.md`.
- [ ] El ZIP no incluye `.dart_tool/`, `build/`, `android/local.properties`,
      `.idea/` ni `google-services.json` real.
- [ ] Subí la entrega al campus virtual antes de la hora límite.
- [ ] Si no pude subir, avisé al docente por el canal indicado **antes** de la
      hora límite y guardé evidencia.

> Entrega mínima si el tiempo se agotó: app que compila con login, rutas
> protegidas y al menos CRUD de citas; README breve; `REGISTRO_IA.md`; reglas;
> captura de `flutter analyze`. Es mejor una entrega parcial honesta y
> explicable que un proyecto que no compila.
