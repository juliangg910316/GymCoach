# MEMORY.md -- GymCoach

## Estado actual (2026-12-08)
- Proyecto Flutter (Android e iOS, `com.juliangg.gym_coach`) con el esqueleto de arquitectura: `Result<T>`, DI (get_it), router, drift (`schemaVersion 4`, esquemas v1–v4 en `drift_schemas/`, test de migración con `SchemaVerifier`), l10n es/pt/en y tema provisional.
- Documentación SDD lista: `docs/constitution.md` y `docs/ESPECIFICACION.md` **aprobadas** (2026-12-04), skill `sdd`, comandos `/sdd-*` y reglas en `.claude/rules/`.
- Spec 001 (`specs/001-ejercicios-y-ajustes/spec.md`) aprobada e **implementada** (2026-12-04). `plan.md` **aprobado** (2026-12-04), con sus dependencias (§2), `characters` permitido en `domain/` (D-3) y los textos `comunErrorCargar`/`comunReintentar`. `tasks.md` **aprobado** (2026-12-04): 10 tareas, bloque A (T1–T8, ⏸ catálogo y unidades en el móvil) y bloque B (T9–T10, ⏸ final). **Bloque A (T1–T8) implementado** (2026-12-04): 81 tests en verde; ⏸ de T8 confirmado por el autor. **Bloque B (T9–T10) implementado** (2026-12-04): 107 tests en verde; ⏸ final de T10 confirmado. **Spec 001 implementada** (validada el 2026-12-04; recorrido manual es/pt/en aprobado). **Cambio 2026-12-05:** selector de idioma en Ajustes (RF-36–RF-39: Idioma del sistema por defecto, es/pt/en, al momento y persistente); spec **aprobada**; `plan.md` **aprobado** (§13; el autor aprobó la columna `idioma` en `preferencias` con schemaVersion 3 y el `IdiomaCubit` de app, creado en `AppRouter.conProveedoresDeApp`); `tasks.md` **aprobado**. **Bloque C (T11–T12) implementado** (2026-12-05): 244 tests en verde, analyze limpio, APK compila; ⏸ de T12 confirmado. **Spec 001 implementada de nuevo** (2026-12-05, con RF-36–RF-39; recorrido del autor aprobado). Decisiones: barra inferior (Ejercicios, Ajustes); predefinidos no editables; propios con borrado → archivado si están en uso; 8 grupos fijos; kg/cm por defecto y unidades independientes; búsqueda + filtro por grupo.
- Supabase: **el proyecto aún no existe** (hace falta para la spec 008). `env.json` (ignorado por git) tendrá `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY`; plantilla en `env.example.json`.
- Git: rama `main` en https://github.com/juliangg910316/GymCoach (público). Primer commit `f4c9ce4` (2026-12-04).

## Experimento: implementación por bloques
- Resultados: 001 (3 bloques, 0 fallos en ⏸), 002 (2, 1 fallo: arrastre), 003 (2, 0), 004 (1, 0), 005 (1, 1 fallo: diálogo con teclado), 006 (1, 0), 007 (1, 0). Ninguna parada antes del ⏸ en ninguna spec.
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
- Widget tests con gráfica: `GraficaSerie` pinta las fechas en el eje, así que `find.text('22 ene')` puede encontrar dos; buscar dentro de un `ListTile` o por otro texto.
- Tests de Cubit con `cubit.stream.listen`: esperar `Future.delayed(Duration.zero)` antes de cancelar, o se pierde el último estado.
- En widget tests, `tester.pageBack()` no encuentra el botón de volver en Flutter 3.47: usar `tester.binding.handlePopRoute()` (botón atrás del sistema).
- Drift: `.check(...)` dentro del getter de una columna da el aviso `recursive_getters`; usar `customConstraints` con el CHECK en SQL.
- Diálogos con campos de texto: `AlertDialog(scrollable: true)`; probar con `tester.view.viewInsets` (teclado) tras abrirlos.
- `Dialog.fullscreen` con su propio `Scaffold`: un `SnackBar` se pinta en todos los `Scaffold` del `ScaffoldMessenger`; en los tests, buscarlo dentro del diálogo.
- `find.bySemanticsLabel` no encuentra un `Semantics` sin acciones: se fusiona con el padre; usar `container: true`.
- `valor(await repo.obtener())!` con `Result<T?>`: Dart infiere mal el genérico y da `null`; escribir `valor<Rutina?>(...)`.
- Al subir `schemaVersion`, los tests de migración deben migrar a la versión actual (`migrateAndValidate(db, <actual>)`), no a la de cuando se escribieron.
- Tests de error de BD: usar `DROP TABLE` (una BD cerrada se reabre sola); solo falla si la operación toca la tabla.
- Dart: `cond ? [...] : x` se lee como `?[` (acceso nulo): poner la lista entre paréntesis. En tests con fakes que esperan, el fake lee su configuración al ejecutarse (en un microtask), no al llamar.
- Widget tests: tras `enterText`, `tester.pump()` antes de `handlePopRoute()`, o `PopScope` aún no tiene el `canPop` nuevo. No volver a montar la app en el mismo test (el navegador conserva la ruta abierta).
- `ReorderableListView`: la fila que se arrastra se dibuja en el Overlay, fuera del `BlocProvider`; no hacer `context.read` en la fila, pasarle callbacks. Probar el arrastre en un widget test (`startGesture` + `kLongPressTimeout`).
- (Heredado de Rueda Viva) RC-3 incluye los textos propios de Flutter/Material: hace falta `flutter_localizations`, no solo `intl`.
- (Heredado de Rueda Viva) No controlar el móvil con `adb shell input`; las comprobaciones interactivas las hace el autor.

## Próximos pasos
- [x] Aprobar `docs/constitution.md` y `docs/ESPECIFICACION.md` (2026-12-04).
- [x] Spec 001 — ejercicios y ajustes, implementada (2026-12-04).
- [x] Spec 002 — spec, plan y tareas **aprobados** (2026-12-04/05). **Bloque A (T1–T7) implementado** (2026-12-05): 197 tests en verde, analyze limpio, APK debug compila; ⏸ de T7 confirmado por el autor (migración v1→v2 correcta en su móvil). **Bloque B (T8–T10) implementado** (2026-12-05): 228 tests en verde, analyze limpio, APK debug compila; ⏸ final de T10 confirmado por el autor tras corregir el arrastre (229 tests). **Spec 002 implementada** (validada el 2026-12-05; recorrido es/pt/en aprobado). `_usado()` ya consulta `ejercicios_planificados` (archivado real de RF-23 de la 001, con test). Desvíos menores del plan: `TipoRutina` en `domain/models/tipo_rutina.dart`; `semanaInicialDelSelector(inicio, tipo, hoy)`; `sumarDias` en `fechas.dart`; CHECK de las tablas como `customConstraints`; errores de nombre de rutina y de día reutilizan `ejercicioFormErrorNombre*`; nuevas ayudas `nombreEjercicio` (textos_dominio) y `formatearPesoEditable` (2 decimales, para el diálogo); `CatalogoEjercicios` con `tocarPredefinidos`.
- [ ] Specs 003–009 (ver `docs/ESPECIFICACION.md`, sección 7).
  - **003 implementada** (2026-12-05): pestaña Hoy, series precargadas, entrenado = ≥1 serie hecha; schemaVersion 4. Observación abierta: al reanudar la app otro día, Hoy sigue en el día anterior (sería `/sdd-change`).
  - **004 implementada** (2026-12-05): Asistencia desde Hoy, adherencia, extras y racha; sin tablas. Huecos menores de tests: cambio de hora, racha que cruza de mes, volumen de 2 años.
  - **005 implementada** (2026-12-06, 430 tests): peso corporal con `fl_chart ^1.3.2` (aprobado), objetivo y schemaVersion 5. Hueco abierto: RNF-4 (1100 registros) sin medir.
  - **006** (`specs/006-medidas/`): spec, plan y tareas **aprobados** (2026-12-06). **Bloque único (T1–T9) implementado** (2026-12-06): 498 tests, analyze limpio, APK compila; schemaVersion 6 (tabla `medidas`). La pantalla de peso pasa a **Cuerpo** (`/cuerpo`) con pestañas Peso | Medidas; comunes nuevos en `ui/core/ui/`: `GraficaSerie`, `SelectorPeriodo` y `confirmar`; `PeriodoGrafica` + `enPeriodo` en `domain/periodo_grafica.dart`. ⏸ de T9 confirmado. **Spec 006 implementada** (validada el 2026-12-07, 498 tests; recorrido es/pt/en y cm/in aprobado en el ⏸). Huecos menores de tests: calendario de la sesión, RF-17 de principio a fin, cambio de hora y RNF-4 (850 medidas) sin medir. Siguiente: spec 007.
  - **007** (`specs/007-progreso/`): spec **aprobada** (2026-12-08); `plan.md` **aprobado** (2026-12-08; sin tablas ni dependencias nuevas; D-5: distintivo como icono 🏆 con «Récord» en tooltip y semántica, aprobado); `tasks.md` **aprobado** (2026-12-08; 6 tareas, un bloque con ⏸ en T6). **Bloque único (T1–T6) implementado** (2026-12-08): 556 tests, analyze limpio, APK compila; ⏸ de T6 confirmado por el autor (2026-12-08). **Spec 007 implementada** (validada el 2026-12-08, 556 tests; recorrido es/pt/en y kg/lb aprobado). Huecos menores de tests: RF-13 (historial sin acciones), pantalla con ejercicio archivado o abierta desde un día pasado, cambio de hora. Siguiente: spec 008 (necesita Supabase). Nuevo: `domain/progreso.dart` (récords con empates al más antiguo, `seriesConRecord` con el día en pantalla), `EntrenamientoRepository.sesiones(ids)`, ruta `/progreso` (argumento `Ejercicio`), `lineaSeries` en `textos_dominio.dart` y `conRecords` en el estado de Hoy. Decisiones del autor: acceso solo desde Hoy (nombre del ejercicio y menú **Ver progreso**); récords (peso máximo, 1RM Epley y mayor volumen) + gráfica del peso máximo por sesión + historial; los de peso corporal se miden en repeticiones; distintivo 🏆 **Récord** en Hoy con el récord **vigente**; sin tablas nuevas.
- [ ] Antes de la 008: crear el proyecto de Supabase y la API key de Claude (y de Gemini) siguiendo `docs/setup/supabase-y-ia.md`.
