# ADR-001: BLoC por funcionalidad y tablero calculado

- **Estado:** aceptado.
- **Contexto:** la consigna exige separación por capas, actualizaciones en tiempo real, pruebas aisladas y un tablero que no duplique datos.
- **Decisión:** citas y medicamentos usan contratos de repositorio y BLoC por funcionalidad; el repositorio expone streams; `ResumenTablero.calcular` filtra y ordena listas en memoria. Auth se separa en `SesionBloc` y `AuthRepository`.
- **Consecuencias:** la UI no llama a Firestore directamente; reglas de negocio pueden probarse sin Firebase; el resumen se actualiza al cambiar cualquiera de las listas. Se mantiene un repositorio de memoria para contingencia.
- **Límites:** el modo memoria no persiste al reiniciar y no comprueba reglas de Firestore. El comportamiento real requiere configuración de Firebase y validación en emulador.
