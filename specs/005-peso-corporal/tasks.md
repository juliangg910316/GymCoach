# Tareas — Spec 005: Peso corporal
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado, con `fl_chart` y la versión 5 de la base de datos aprobados por el autor). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## Bloque A — Peso corporal completo

- [x] **T1. Dominio: registro, validación y cálculos del peso; formato del cambio.** RF-2, RF-3, RF-5, RF-9, RF-12, RF-14, RF-19
  - `domain/models/registro_peso.dart`; `pesoObjetivoKg` en `Preferencias`; `domain/peso_corporal.dart` (`validarPeso`, `limitesPeso`, `pesoActual`, `cambioEnDias`, `distanciaAlObjetivo`, `PeriodoPeso` + `registrosDelPeriodo`, `conDiferencias`, `hayRegistroEn`; plan §4.1–§4.4); `formatearCambioPeso` en `utils/formatters.dart`.
  - Tests: `test/domain/peso_corporal_test.dart` con el ejemplo de la spec (plan §9) y `formatters_test.dart` (signo, 0, lb).
  - Hecho cuando: esos tests pasan junto con todos los anteriores.

- [x] **T2. Base de datos v5 y migración.** RNF-5
  - Tabla `registros_peso` (`dia` único, `peso_kg > 0`) y columna `peso_objetivo_kg` en `preferencias`; `schemaVersion` 5 con `if (from < 5)`; `drift_schema_v5.json` y `test/generated_migrations/` regenerados.
  - Tests: `migracion_test.dart`: v4 → v5 (entrenamiento, rutina, ejercicio propio, preferencias en lb) con los datos intactos, la tabla nueva vacía y el objetivo nulo; v1 → v5.
  - Hecho cuando: los tests de migración pasan y `build_runner` no deja cambios pendientes.

- [x] **T3. Repositorios: peso y objetivo.** RF-9, RF-13–RF-18, RF-22
  - `PesoRepository` + `PesoRepositoryDrift` (`listar`, `guardar` con `sustituye` en transacción, `borrar`; plan §4.6); `guardarPesoObjetivo` y lectura del objetivo en las preferencias; `FakePesoRepository` y objetivo en `FakePreferenciasRepository`; `registerLazySingleton<PesoRepository>`.
  - Tests: `peso_repository_drift_test.dart` (BD en memoria, plan §9) y `preferencias_repository_drift_test.dart` (fijar, leer y quitar el objetivo).
  - Hecho cuando: esos tests pasan.

- [x] **T4. Cubit de peso.** RF-2–RF-5, RF-13–RF-18, RF-21, RF-22
  - `ui/peso/view_model/peso_state.dart` + `peso_cubit.dart` (plan §4.7): `cargar`, `cambiarPeriodo` (sin volver a leer), `guardar`, `borrar` y `guardarObjetivo` que devuelven `bool`; reloj inyectado; `registerFactory<PesoCubit>`.
  - Tests: `peso_cubit_test.dart` (reloj fijo en el 22 de enero de 2026, fakes).
  - Hecho cuando: esos tests pasan.

- [x] **T5. Pantalla con resumen, periodo, gráfica y lista; ruta y botón en Hoy.** RF-1–RF-9, RF-19–RF-21
  - Añadir `fl_chart: ^1.3.2` (aprobado). `PesoScreen` (resumen, `SegmentedButton` de periodo, lista, vacío y error), `GraficaPeso` (plan §4.5: días reales en el eje X, objetivo discontinuo, tooltip), `RouteNames.pesoCorporal` + ruta en `AppRouter`, botón **Peso corporal** en `_BarraDia`; textos de la pantalla en los tres ARB.
  - Tests: `peso_screen_test.dart` (resumen, cambios, objetivo, periodos, `LineChart` o mensaje con 1 registro, lista con diferencias, vacío, error con Reintentar; en lb y en en) y `entrenamiento_screen_test.dart` (el botón abre `/peso`).
  - Hecho cuando: esos tests pasan.

- [x] **T6. Añadir, editar, sustituir y borrar un peso.** RF-10–RF-16, RF-22, RNF-3
  - `dialogo_peso.dart` (fecha hasta hoy, peso con autofocus y unidad, error de rango, **Borrar** al editar → `AccionPeso`); en la pantalla, **Añadir peso**, tocar un registro, confirmación de sustituir (RF-14) y de borrar (RF-16), y si falla el guardado `SnackBar` + diálogo reabierto con lo escrito (D-3). ARB.
  - Tests: `peso_screen_test.dart` (amplía): error "Entre 20 y 300 kg" y en lb "Entre 44,1 y 661,4 lb"; guardar el de hoy en 4 toques; sustituir (cancelar sigue con lo escrito, aceptar sustituye); editar cambiando la fecha; borrar con confirmación; fallo al guardar reabre el diálogo con el texto.
  - Hecho cuando: esos tests pasan.

- [x] **T7. Peso objetivo.** RF-3, RF-6, RF-17, RF-18, RF-20
  - `dialogo_objetivo.dart` (misma validación, **Quitar objetivo** si ya hay); menú ⋮ → **Peso objetivo**; "Objetivo: …" en el estado vacío. ARB.
  - Tests: `peso_screen_test.dart` (amplía): fijar el objetivo → "A 3,2 kg del objetivo (75 kg)"; quitarlo (con el botón y dejando el campo vacío) sin confirmación; error de rango; vacío con objetivo.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala **encima** de la versión actual (`flutter run --dart-define-from-file=env.json`).
    1. Tus rutinas, entrenamientos, asistencia, ejercicios propios y ajustes siguen igual (migración v5).
    2. En **Hoy** hay dos botones (asistencia y báscula) y la fecha de la cabecera se sigue leyendo. Toca la báscula: "Aún no has registrado tu peso…".
    3. **Añadir peso**: el teclado admite coma decimal; escribe tu peso de hoy y **Guardar** (4 toques desde Hoy). Añade 3–4 pesos de días pasados con el calendario (no deja elegir días futuros). Escribe `400`: sale el error de rango.
    4. Añade otro peso en un día que ya tiene uno: pide **Sustituir**. Toca un registro, cámbiale la fecha y el peso; borra otro con confirmación.
    5. La gráfica: puntos unidos, huecos proporcionales al tiempo, cambia entre 30 días / 90 días / Todo; toca un punto y ves su fecha y peso. El resumen muestra el peso actual y los cambios a 7 y 30 días que existan.
    6. Menú ⋮ → **Peso objetivo**: fija uno; aparece la línea discontinua en la gráfica y "A … del objetivo"; quítalo.
    7. Cambia a **lb** en Ajustes y vuelve: todo en lb (resumen, gráfica, lista, diálogos y el error "Entre 44,1 y 661,4 lb").
    8. Vistazo en **Português** y **English**: textos, fechas cortas y formato de los números.

    Por qué: es la migración con tus datos reales, la gráfica de la librería nueva y el teclado en el móvil, que los tests no pueden ver.
