# Tareas — Spec 003: Entrenamientos
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## Bloque A — Pestaña Hoy con lo previsto y base de datos v4

- [x] **T1. Dominio: modelos del entrenamiento, reglas del día y validación de una serie.** RF-2, RF-3, RF-6, RF-7, RF-15–RF-18, RF-24
  - Crear `domain/models/entrenamiento.dart` (`Serie`, `EjercicioRealizado`, `Entrenamiento`, `UltimaVez`), `domain/entrenamiento_del_dia.dart` (`previstoPara`, `desdePrevisto`, `esDiaEntrenado`, `serieNueva`, `seriesDeUltimaVez`, `puedeAvanzar`, `maxSeriesPorEjercicio`) y `domain/validaciones_entrenamiento.dart` (`validarSerie` → `ValidacionSerie`) según el plan §4.1–§4.2.
  - Tests: `test/domain/entrenamiento_del_dia_test.dart` y `test/domain/validaciones_entrenamiento_test.dart` con los casos del plan §9 (sin rutina, antes del inicio, descanso, semana 4 del ejemplo, 10 series, peso `null`, serie nueva, entrenado, la última vez con el ejercicio dos veces, cambio de año; reps y pesos válidos e inválidos, `100` en lb → 45,36, vacío → 0).
  - Hecho cuando: esos tests pasan junto con todos los anteriores.

- [x] **T2. Base de datos v4: tablas de entrenamientos y migración.** RNF-4
  - Tablas `entrenamientos`, `ejercicios_realizados` y `series` (plan §7) con sus `CHECK`, `UNIQUE` y cascadas; `schemaVersion` 4 con `if (from < 4)`; `drift_schema_v4.json` y `test/generated_migrations/` regenerados.
  - Tests: `migracion_test.dart` migra a v4: v3 → v4 (ejercicio propio, rutina con un día, preferencias en lb y pt) y v1 → v4, con los datos intactos y el esquema igual al v4.
  - Hecho cuando: los tests de migración pasan y `build_runner` no deja cambios pendientes.

- [x] **T3. Repositorio de entrenamientos y ejercicio en uso.** RF-9, RF-10, RF-16, RF-23–RF-28
  - `EntrenamientoRepository` + `EntrenamientoRepositoryDrift` (`obtener`, `guardar` en transacción, `ultimasVeces`; plan §4.3–§4.4). `_usado` de `EjercicioRepositoryDrift` también mira `ejercicios_realizados`. `test/fakes/fake_entrenamiento_repository.dart` (cuenta guardados, puede fallar). Registro en DI (lazy singleton).
  - Tests: `entrenamiento_repository_drift_test.dart` (BD en memoria, casos del plan §9) y `ejercicio_repository_drift_test.dart` (un propio usado solo en un entrenamiento se archiva y se sigue mostrando).
  - Hecho cuando: esos tests pasan.

- [x] **T4. Cubit de la pestaña Hoy: carga y cambio de día.** RF-2–RF-10, RF-29
  - `ui/entrenamiento/view_model/entrenamiento_state.dart` + `entrenamiento_cubit.dart`: estado del plan §4.5, `cargar()` (lo previsto o lo guardado, unidad, últimas veces sin bloquear si fallan) e `irA(fecha)` (nunca después de hoy). Reloj inyectado. `registerFactory<EntrenamientoCubit>`.
  - Tests: `entrenamiento_cubit_test.dart` (reloj fijo en el jueves 22 de enero de 2026): hoy con lo previsto; sin rutina; descanso; guardado que no cambia al cambiar la rutina; `irA` hacia atrás y tope en hoy; recargar conserva el día; error de carga.
  - Hecho cuando: esos tests pasan.

- [x] **T5. Pestaña Hoy en la app: cabecera, días y ejercicios previstos.** RF-1–RF-8, RF-11, RF-17, RF-23, RF-29
  - `HomeScreen` con 4 pestañas (Hoy inicial); `EntrenamientoCubit` en el `MultiBlocProvider` de `home`; `EntrenamientoScreen` con la cabecera (flechas, fecha con calendario hasta hoy, **Hoy**, nombre del día · Semana n, **Entrenado**), estados vacíos (sin rutina / descanso / vacío) y error con **Reintentar**; `TarjetaEjercicio` y `FilaSerie` que muestran las series precargadas (peso en la unidad elegida y reps), aún sin interacción. ARB de la cabecera, los estados vacíos y las columnas en es/pt/en; `appDePrueba` con `EntrenamientoCubit`.
  - Tests: `home_screen_test.dart` (4 pestañas, empieza en Hoy, Rutina accesible); `entrenamiento_screen_test.dart`: cabecera "Hoy · …" con "Semana 2", siguiente desactivada, anterior y **Hoy**, estados vacíos con **Añadir ejercicio**, series "45,36" en kg y "100" en lb, error con Reintentar, en es y en.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala **encima** de la versión actual (`flutter run --dart-define-from-file=env.json`).
    1. La app abre en la pestaña **Hoy**; tu rutina, tus ejercicios propios, las unidades y el idioma siguen igual (migración v4).
    2. Hoy muestra el nombre del día de tu rutina (y la semana si es mensual) y sus ejercicios con las series precargadas con el peso objetivo. Cambia a lb en Ajustes y vuelve: los pesos se ven en lb.
    3. Flecha anterior unas cuantas veces: cada día muestra lo previsto, "Día de descanso" en los de descanso, y aparece **Hoy** para volver. La flecha siguiente está desactivada en hoy.
    4. Toca la fecha: el calendario no deja elegir días futuros. Repite en pt y en (Ajustes → Idioma): cabecera, calendario y mensajes en ese idioma.

    Por qué: es la migración con tus datos reales, y conviene ver la pestaña nueva y el calendario en el móvil antes de construir el registro encima.

## Bloque B — Registrar el entrenamiento

- [ ] **T6. Cubit: registrar las series con guardado automático.** RF-9, RF-12–RF-19, RF-26, RF-30
  - `marcar`, `cambiarPeso`, `cambiarReps`, `anadirSerie`, `quitarSerie` y `_guardar` encadenado (plan §4.5, D-3, D-9), con errores por serie y `falloGuardar`; claves locales estables (D-8).
  - Tests: `entrenamiento_cubit_test.dart` (amplía): el primer cambio guarda todo lo previsto; marcar guarda y el día pasa a entrenado; desmarcar conserva valores; peso `100` en lb → 45,36; reps no válidas no guardan y bloquean marcar; peso vacío → 0; añadir serie (copia la última, tope 10); no se quita una serie hecha; guardados en orden; error al marcar (no queda hecha) y al escribir (se conserva).
  - Hecho cuando: esos tests pasan.

- [ ] **T7. Pantalla: series interactivas.** RF-11–RF-19, RF-30, RNF-2
  - `FilaSerie` con campos de peso (teclado decimal, símbolo de la unidad) y reps (numérico), `Checkbox` (desactivado con errores) y quitar (solo sin hacer); **Añadir serie** (desactivado con 10); `SnackBar` del error de guardado; etiquetas de accesibilidad y textos en los ARB.
  - Tests: `entrenamiento_screen_test.dart` (amplía): 4 toques marcan 4 series y aparece **Entrenado**; "Entre 1 y 100" junto al campo y el `Checkbox` desactivado; peso en lb; **Añadir serie** y su tope; quitar solo en series sin hacer; `SnackBar` al fallar el guardado.
  - Hecho cuando: esos tests pasan.

- [ ] **T8. Añadir y quitar ejercicios.** RF-20–RF-23
  - Cubit: `anadirEjercicio` (3 × 10, sin peso, tope 20, pide su última vez) y `quitarEjercicio`. Pantalla: **Añadir ejercicio** abre el selector existente; menú **Quitar ejercicio** con confirmación si tiene series hechas; vacío guardado con su mensaje. ARB.
  - Tests: Cubit (añadir, tope 20, mismo ejercicio dos veces, quitar y quedar vacío sin volver a lo previsto); pantalla (añadir desde un selector de prueba, confirmación con el nombre, quitar sin preguntar si no hay series hechas, **Añadir ejercicio** desactivado con 20).
  - Hecho cuando: esos tests pasan.

- [ ] **T9. La última vez.** RF-24, RF-25
  - `formatearFechaCorta`; línea "La última vez ({fecha}): …" en `TarjetaEjercicio` (peso con la unidad, `× reps` con peso 0, separadas por ` · `); ARB.
  - Tests: `formatters_test.dart` (fecha corta en es/pt/en); `entrenamiento_screen_test.dart`: "La última vez (12 ene): 60 kg × 8 · …" en es y "Last time (Jan 12): …" en en, `× 12` con peso 0, sin línea si no hay última vez.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** con la app instalada encima:
    1. En **Hoy**, marca las series de un ejercicio previsto: un toque por serie, y aparece **Entrenado**. Cambia un peso (con coma decimal) y unas reps; escribe `0` en reps: sale "Entre 1 y 100" y no se puede marcar esa serie.
    2. **Añadir serie** copia la última; quita una serie sin hacer; comprueba que una hecha no tiene botón de quitar.
    3. **Añadir ejercicio** (uno no previsto) y regístralo; quita otro con series hechas: pide confirmación.
    4. A mitad, **fuerza el cierre** de la app (desde la multitarea) y ábrela: todo lo marcado y escrito sigue ahí.
    5. Edita ese día en la pestaña Rutina (quita un ejercicio) y vuelve a Hoy: el entrenamiento registrado no cambia.
    6. Ve a un día pasado de descanso, añade un ejercicio y marca una serie: queda **Entrenado**. Vuelve a hoy: ese ejercicio muestra "La última vez (…)" con lo que registraste. Cambia a lb: la línea y los campos se ven en lb.
    7. Borra desde el catálogo un ejercicio propio que solo usaste en un entrenamiento: se archiva y el entrenamiento lo sigue mostrando.
    8. Repite un vistazo en pt y en: textos, fechas y la línea de la última vez.

    Por qué: es el uso real en el gimnasio (teclados, toques, coma decimal) y el cierre forzado de la app, que ningún test puede simular.
