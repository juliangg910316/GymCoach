# MEMORY.md -- GymCoach

## Estado actual (2026-12-04)
- Proyecto Flutter (Android e iOS, `com.juliangg.gym_coach`) con el esqueleto de arquitectura: `Result<T>`, DI (get_it), router, drift (`schemaVersion 4`, esquemas v1–v4 en `drift_schemas/`, test de migración con `SchemaVerifier`), l10n es/pt/en y tema provisional.
- Documentación SDD lista: `docs/constitution.md` y `docs/ESPECIFICACION.md` **aprobadas** (2026-12-04), skill `sdd`, comandos `/sdd-*` y reglas en `.claude/rules/`.
- Spec 001 (`specs/001-ejercicios-y-ajustes/spec.md`) aprobada e **implementada** (2026-12-04). `plan.md` **aprobado** (2026-12-04), con sus dependencias (§2), `characters` permitido en `domain/` (D-3) y los textos `comunErrorCargar`/`comunReintentar`. `tasks.md` **aprobado** (2026-12-04): 10 tareas, bloque A (T1–T8, ⏸ catálogo y unidades en el móvil) y bloque B (T9–T10, ⏸ final). **Bloque A (T1–T8) implementado** (2026-12-04): 81 tests en verde; ⏸ de T8 confirmado por el autor. **Bloque B (T9–T10) implementado** (2026-12-04): 107 tests en verde; ⏸ final de T10 confirmado. **Spec 001 implementada** (validada el 2026-12-04; recorrido manual es/pt/en aprobado). **Cambio 2026-12-05:** selector de idioma en Ajustes (RF-36–RF-39: Idioma del sistema por defecto, es/pt/en, al momento y persistente); spec **aprobada**; `plan.md` **aprobado** (§13; el autor aprobó la columna `idioma` en `preferencias` con schemaVersion 3 y el `IdiomaCubit` de app, creado en `AppRouter.conProveedoresDeApp`); `tasks.md` **aprobado**. **Bloque C (T11–T12) implementado** (2026-12-05): 244 tests en verde, analyze limpio, APK compila; ⏸ de T12 confirmado. **Spec 001 implementada de nuevo** (2026-12-05, con RF-36–RF-39; recorrido del autor aprobado). Decisiones: barra inferior (Ejercicios, Ajustes); predefinidos no editables; propios con borrado → archivado si están en uso; 8 grupos fijos; kg/cm por defecto y unidades independientes; búsqueda + filtro por grupo.
- Supabase: **el proyecto aún no existe** (hace falta para la spec 008). `env.json` (ignorado por git) tendrá `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY`; plantilla en `env.example.json`.
- Git: rama `main` en https://github.com/juliangg910316/GymCoach (público). Primer commit `f4c9ce4` (2026-12-04).

## Experimento: implementación por bloques
- Spec 001: 3 bloques (8 + 2 tareas, y 2 del cambio de idioma), ninguna parada antes del ⏸ y 0 fallos en los puntos de control.
- Spec 002: 2 bloques (7 + 3 tareas), ninguna parada antes del ⏸ y 1 fallo en un punto de control (arrastre en `ReorderableListView`), que ningún test cubría.
- Spec 003: 2 bloques (5 + 4 tareas), ninguna parada antes del ⏸ y 0 fallos en los puntos de control.
- Spec 004: 1 bloque (5 tareas), ninguna parada antes del ⏸ y 0 fallos en el punto de control.
- Spec 005: 1 bloque (7 tareas), ninguna parada antes del ⏸ y 1 fallo en el punto de control (diálogo desbordado con el teclado), que ningún test cubría.
- En este proyecto se prueba implementar varias tareas seguidas y parar solo en los puntos de control `⏸` (prueba manual o acción del autor). Registro de cada bloque en `docs/experimento-bloques.md`.
- Pregunta que debe responder: ¿se gana tiempo sin perder calidad (tests, analyze, desvíos del plan detectados a tiempo)?

## Decisiones (y por qué)
- App personal, datos locales con drift: la información es relacional (rutina → día → ejercicio → serie) y no necesita la nube en la v1.
- Supabase solo para Auth anónima + Edge Function `ai-coach`: la clave de la IA no puede ir en la app. NestJS y Firebase descartados (2026-12-04; ver la nota del vault).
- IA: Claude Opus 5.5 principal, Gemini alternativo tras una interfaz común; se compararán con casos reales.
- Kg y cm en la base de datos; lb e in solo en la UI.
- Interfaz en es, pt y en; si el móvil está en otro idioma, inglés (decisión del autor). Docs y commits en español.
- Una sola rutina, semanal (1 semana) o mensual (ciclo de 4 semanas, para progresión y descarga) a elección; mismo modelo con `semana` 1–4 en cada día. Una nueva sustituye a la actual con confirmación y sin borrar el historial. Se puede entrenar algo distinto a lo previsto y registrar o editar cualquier día pasado (2026-12-04).
- Tests primero (como MeuBolso y DShaddai): además son la red de seguridad de la implementación por bloques.

## Errores a evitar
- Tests de Cubit con `cubit.stream.listen`: esperar `Future.delayed(Duration.zero)` antes de cancelar, o se pierde el último estado.
- En widget tests, `tester.pageBack()` no encuentra el botón de volver en Flutter 3.47: usar `tester.binding.handlePopRoute()` (botón atrás del sistema).
- `dart format` reindenta los tests: aplicar los reemplazos de texto después de formatear, no antes.
- Drift: `real().check(pesoKg…)` da el aviso `recursive_getters`; usar `customConstraints` con el CHECK en SQL.
- Diálogos con campos de texto: `AlertDialog(scrollable: true)`; probar con `tester.view.viewInsets` (teclado) tras abrirlos.
- `find.bySemanticsLabel` no encuentra un `Semantics` sin acciones: se fusiona con el padre; usar `container: true`.
- `valor(await repo.obtener())!` con `Result<T?>`: Dart infiere mal el genérico y da `null`; escribir `valor<Rutina?>(...)`.
- drift: `.check(columna.isBetweenValues(...))` dentro del getter da el lint `recursive_getters`; usar `customConstraints` de la tabla.
- Al subir `schemaVersion`, los tests de migración deben migrar a la versión actual (`migrateAndValidate(db, <actual>)`), no a la de cuando se escribieron.
- Tests de error de BD: borrar una tabla solo falla si la operación la toca de verdad (guardar datos antes de `DROP TABLE`).
- Dart: `cond ? [...] : x` se lee como `?[` (acceso nulo): poner la lista entre paréntesis. En tests con fakes que esperan, el fake lee su configuración al ejecutarse (en un microtask), no al llamar.
- Widget tests: tras `enterText`, `tester.pump()` antes de `handlePopRoute()`, o `PopScope` aún no tiene el `canPop` nuevo. No volver a montar la app en el mismo test (el navegador conserva la ruta abierta).
- `ReorderableListView`: la fila que se arrastra se dibuja en el Overlay, fuera del `BlocProvider`; no hacer `context.read` en la fila, pasarle callbacks. Probar el arrastre en un widget test (`startGesture` + `kLongPressTimeout`).
- Widget tests con listas largas: la pantalla de prueba es 800×600; agrandar `tester.view.physicalSize` (y `addTearDown(tester.view.reset)`).
- (Heredado de Rueda Viva) RC-3 incluye los textos propios de Flutter/Material: hace falta `flutter_localizations`, no solo `intl`.
- (Heredado de Rueda Viva) No controlar el móvil con `adb shell input`; las comprobaciones interactivas las hace el autor.

## Próximos pasos
- [x] Aprobar `docs/constitution.md` y `docs/ESPECIFICACION.md` (2026-12-04).
- [x] Spec 001 — ejercicios y ajustes, implementada (2026-12-04).
- [x] Spec 002 — spec, plan y tareas **aprobados** (2026-12-04/05). **Bloque A (T1–T7) implementado** (2026-12-05): 197 tests en verde, analyze limpio, APK debug compila; ⏸ de T7 confirmado por el autor (migración v1→v2 correcta en su móvil). **Bloque B (T8–T10) implementado** (2026-12-05): 228 tests en verde, analyze limpio, APK debug compila; ⏸ final de T10 confirmado por el autor tras corregir el arrastre (229 tests). **Spec 002 implementada** (validada el 2026-12-05; recorrido es/pt/en aprobado). `_usado()` ya consulta `ejercicios_planificados` (archivado real de RF-23 de la 001, con test). Desvíos menores del plan: `TipoRutina` en `domain/models/tipo_rutina.dart`; `semanaInicialDelSelector(inicio, tipo, hoy)`; `sumarDias` en `fechas.dart`; CHECK de las tablas como `customConstraints`; errores de nombre de rutina y de día reutilizan `ejercicioFormErrorNombre*`; nuevas ayudas `nombreEjercicio` (textos_dominio) y `formatearPesoEditable` (2 decimales, para el diálogo); `CatalogoEjercicios` con `tocarPredefinidos`.
- [ ] Specs 003–009 (ver `docs/ESPECIFICACION.md`, sección 7). **Spec 003 implementada** (`specs/003-entrenamientos/`, validada el 2026-12-05, 330 tests; recorrido es/pt/en aprobado): pestaña Hoy inicial, series precargadas del plan, entrenado = ≥1 serie hecha, guardado automático, línea «la última vez»; schemaVersion 4. Observación abierta: al reanudar la app otro día sin que se cierre, Hoy sigue en el día anterior (igual que Rutina); cambiarlo sería `/sdd-change`. `docs/ESPECIFICACION.md` actualizada el 2026-12-05 con lo decidido en 001–004. **Spec 004** (`specs/004-asistencia/`): spec, plan y tareas **aprobados** (2026-12-05); sin tablas nuevas. Pantalla Asistencia desde Hoy, faltas con la rutina actual desde su inicio, adherencia del mes y de 4 semanas, extras aparte y racha de semanas. **Bloque único (T1–T5) implementado** (2026-12-05): 373 tests, analyze limpio, APK compila; ⏸ de T5 confirmado. **Spec 004 implementada** (validada el 2026-12-05, 373 tests; recorrido es/pt/en aprobado en el ⏸). Huecos menores de tests, opcionales: cambio de hora, racha que cruza de mes, «Racha: 1 semana» y volumen de 2 años (RNF-3). Spec 005 (`specs/005-peso-corporal/`): spec **aprobada** (2026-12-06); plan **aprobado** (2026-12-06; el autor aprobó `fl_chart ^1.3.2`, la tabla `registros_peso` y la columna `peso_objetivo_kg` con schemaVersion 5; tareas **aprobadas**). **Bloque único (T1–T7) implementado** (2026-12-06): 425 tests, analyze limpio, APK compila; schemaVersion 5; ⏸ de T7 confirmado (tras corregir un desbordamiento del diálogo con el teclado). **Spec 005 implementada** (validada el 2026-12-06, 430 tests; recorrido es/pt/en y kg/lb aprobado en el ⏸). En la validación se corrigió RF-22: tras un borrado fallido el diálogo vuelve a abrirse, y al fallar «Quitar objetivo» conserva el valor. Hueco abierto: RNF-4 (1100 registros) sin medir. Siguiente: spec 006 (medidas): pantalla desde un botón en la barra de Hoy, un peso por día (pasados sí), gráfica con librería externa (**fl_chart aprobado por el autor**, 2026-12-06), cambios a 7 y 30 días y peso objetivo.
- [ ] Antes de la 008: crear el proyecto de Supabase y la API key de Claude (y de Gemini) siguiendo `docs/setup/supabase-y-ia.md`.
