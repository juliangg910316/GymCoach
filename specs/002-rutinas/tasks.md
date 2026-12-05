# Tareas — Spec 002: Rutinas
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde (incluidos los 107 tests de la spec 001).

## Bloque A — Migración a v2 y pestaña Rutina: crear, ver, editar, copiar, sustituir y borrar la rutina

- [x] **T1. Dominio de fechas y del ciclo.** RF-4, RF-5, RF-6, RF-8, RF-12
  - Crear `domain/fechas.dart` y `domain/ciclo.dart` (plan §4.1).
  - Tests: `test/domain/fechas_test.dart` (`soloFecha`, `lunesDe` con domingo y cambio de mes y año, `diasEntre` con el cambio de hora del 29 de marzo de 2026, ida y vuelta `yyyy-MM-dd`) y `test/domain/ciclo_test.dart` (semanal = 1; 2025-12-29 → 2026-01-22 = semana 4; 5 semanas → 2; antes del inicio → `null`; domingo; fecha por defecto; último lunes permitido; martes y lunes de dentro de dos semanas no válidos; semana inicial del selector).
  - Hecho cuando: los dos archivos de test pasan.

- [x] **T2. Dominio de la rutina: modelos, validaciones y copia de semana.** RF-9, RF-13, RF-17, RF-18, RF-19, RF-22, RF-23
  - Crear `domain/models/rutina.dart` (`TipoRutina`, `Rutina`, `DiaRutina`, `EjercicioPlanificado`), `domain/validaciones_rutina.dart` (plan §4.2) y `domain/copiar_semana.dart`. Ejecutar `build_runner`.
  - Tests: `test/domain/validaciones_rutina_test.dart` (nombre de rutina vacío / 40 / 41; nombre de día opcional; series 0/1/10/11/"a"/"2,5"; reps 0/1/100/101; peso vacío, 0, `100` en lb → 45,36, `22,5`, `1000`, `1000,01`, `-5`, `abc`; varios errores a la vez) y `test/domain/copiar_semana_test.dart` (copia completa, sustitución del destino, origen vacío, `semanaTieneEntrenamiento`, `Rutina.dia` de un día de descanso).
  - Hecho cuando: los dos archivos de test pasan.

- [x] **T3. Base de datos v2, migración y ejercicio en uso.** RNF-3, RF-27 (completa RF-23 de la spec 001)
  - Añadir las tablas `rutinas`, `dias_rutina` y `ejercicios_planificados` (plan §7), `schemaVersion = 2` y `onUpgrade` de 1 → 2. Guardar `drift_schemas/drift_schema_v2.json` y generar `test/generated_migrations/`. Completar `EjercicioRepositoryDrift._usado()` (plan §4.6).
  - Tests: `test/data/services/database/migracion_test.dart` (v1 → v2 con un propio, uno archivado y las preferencias en lb/in: los datos siguen y el esquema coincide con el v2). Ampliar `ejercicio_repository_drift_test.dart`: un propio usado en un día de la rutina se archiva al borrarlo (insertando la rutina directamente en la BD del test) y `estaEnUso` devuelve `true`.
  - Hecho cuando: los tests pasan y existen `drift_schema_v2.json` y `test/generated_migrations/`.

- [x] **T4. Repositorio de rutinas.** RF-7, RF-10, RF-12, RF-20, RF-23, RF-24, RF-25, RF-26, RF-27, RF-29
  - Crear el contrato `RutinaRepository` y `RutinaRepositoryDrift` (plan §4.3–§4.5), y el fake `test/fakes/fake_rutina_repository.dart`.
  - Tests: `test/data/repositories/rutina_repository_drift_test.dart` (sin rutina → `null`; crear; crear de nuevo sustituye; editar sin tocar los días; `guardarDia` con orden, peso nulo, mismo `id` al guardar de nuevo y día vacío que elimina la fila y el nombre; copiar semana anterior; borrar en cascada sin tocar el catálogo; un ejercicio archivado se devuelve en la rutina; fallo de la BD → `Result.error`).
  - Hecho cuando: el test pasa.

- [x] **T5. Textos de la rutina y formato de fechas.** RF-3, RF-6, RC-3
  - Añadir a los tres ARB todas las claves del plan §6. Ampliar `textos_dominio.dart` (`nombreDiaSemana`, `nombreTipoRutina`) y `utils/formatters.dart` (`formatearFechaLarga`, `formatearFecha`).
  - Tests: ampliar `textos_dominio_test.dart` (los 7 días y los 2 tipos en es, pt y en) y `formatters_test.dart` (`lunes 8 de diciembre`, `segunda-feira, 8 de dezembro`, `Monday, December 8`, y la fecha con año).
  - Hecho cuando: los tests pasan y `flutter gen-l10n` no avisa de claves que falten.

- [x] **T6. Cubits de la rutina y de su formulario.** RF-2, RF-3, RF-4, RF-5, RF-6, RF-7, RF-8, RF-9, RF-10, RF-11, RF-12, RF-22, RF-23, RF-24, RF-25, RF-26, RF-29
  - Crear `RutinaState`/`RutinaCubit` y `RutinaFormState`/`RutinaFormCubit`, ambos con el reloj inyectado.
  - Tests: `test/ui/rutina/view_model/rutina_cubit_test.dart` (reloj fijo el 2026-01-22: sin rutina; semanal; mensual con semana inicial = semana de hoy y día de hoy; antes del inicio; `elegirSemana`; copiar Ok y error; borrar Ok y error; error de carga) y `test/ui/rutina_form/view_model/rutina_form_cubit_test.dart` (valores por defecto; errores de nombre; fecha no válida rechazada; crear; editar con tipo fijo; error al guardar que conserva los datos).
  - Hecho cuando: los dos archivos de test pasan.

- [x] **T7. Pestaña Rutina y formulario de rutina.** RF-1, RF-2, RF-3, RF-4, RF-5, RF-6, RF-7, RF-8, RF-9, RF-10, RF-11, RF-22, RF-23, RF-24, RF-25
  - Crear `RutinaScreen` (estado vacío, cabecera, selector de semana, 7 días, Copiar la semana anterior, menú y diálogos) y `RutinaFormScreen` (selector de fecha solo de lunes). Añadir la pestaña Rutina como primera en `HomeScreen`, la ruta `/rutina/formulario` y los Cubits en la DI. Tocar un día todavía no abre nada (la pantalla del día llega en T10).
  - Tests: `test/ui/rutina/widgets/rutina_screen_test.dart` (estado vacío en es; 7 días con Descanso / nombre / "{n} ejercicios" en pt; marcas Hoy; "Empieza el…"; selector solo si es mensual; Copiar desactivado o con confirmación; diálogos de Nueva y Borrar con el nombre), `test/ui/rutina_form/widgets/rutina_form_screen_test.dart` (valores por defecto, tipo deshabilitado al editar, errores, guardar cierra) y ampliar `home_screen_test.dart` (tres pestañas, empieza en Rutina).
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala la nueva versión **encima** de la actual, sin desinstalar (`flutter run` en el móvil donde ya probaste la spec 001).
    1. La app abre en la pestaña **Rutina** con el mensaje "Aún no tienes rutina…" y el botón **Crear rutina**.
    2. En **Ejercicios** siguen tus ejercicios propios, y en **Ajustes** las unidades que elegiste.
    3. Crea una rutina **Mensual** con fecha de inicio en un lunes de hace 2 semanas. El selector abre en la **Semana 3**, marcada como Hoy, y el día de hoy aparece marcado. Todos los días salen como "Descanso".
    4. El selector de fecha solo permite lunes, y como mucho el de la semana que viene.
    5. **Editar rutina**: cambia la fecha de inicio al lunes de esta semana. Ahora la semana de hoy es la 1. El tipo no se puede cambiar.
    6. **Nueva rutina**: confirma y cancela el formulario; la rutina anterior sigue. **Borrar rutina**: confirma y vuelve el estado vacío.

    Por qué: es la primera migración de la base de datos con tus datos reales del móvil, y conviene confirmarla antes de construir los días encima.

## Bloque B — Días de la rutina: ejercicios planificados

- [x] **T8. Selector de ejercicios (catálogo reutilizable).** RF-14, RF-28
  - Extraer `CatalogoEjercicios` de `EjerciciosScreen` sin cambiar su comportamiento, y crear `SelectorEjercicioScreen` (tocar un ejercicio lo devuelve) con su ruta `/ejercicio/elegir`.
  - Tests: `test/ui/selector_ejercicio/widgets/selector_ejercicio_screen_test.dart` (catálogo sin archivados, búsqueda, tocar un predefinido o un propio lo devuelve). Los tests de `ejercicios_screen_test.dart` de la spec 001 siguen pasando sin cambios.
  - Hecho cuando: los tests nuevos y los de la 001 pasan.

- [x] **T9. Cubit del día de la rutina.** RF-13, RF-15, RF-16, RF-17, RF-18, RF-19, RF-20, RF-21, RF-29
  - Crear `DiaRutinaState`/`DiaRutinaCubit` (plan §4.7).
  - Tests: `test/ui/dia_rutina/view_model/dia_rutina_cubit_test.dart` (cargar un día de entrenamiento y uno de descanso; añadir con 3×10; editar, quitar y mover; `hayCambios`; límite de 20; `validarEjercicio` en lb → 45,36 kg; guardar; guardar sin ejercicios; error al guardar que conserva la lista).
  - Hecho cuando: el test pasa.

- [x] **T10. Pantalla del día y diálogo del ejercicio planificado.** RF-13, RF-15, RF-16, RF-17, RF-18, RF-19, RF-20, RF-21, RNF-4
  - Crear `DiaRutinaScreen` (lista reordenable, Añadir, Guardar, `PopScope` con "¿Descartar los cambios?") y `DialogoEjercicioPlanificado`. Añadir la ruta `/rutina/dia` y su Cubit a la DI. Tocar un día en `RutinaScreen` abre su pantalla y recarga al volver.
  - Tests: `test/ui/dia_rutina/widgets/dia_rutina_screen_test.dart` (título; añadir en 3 toques con un selector de prueba y ver "3 × 10"; errores del diálogo; "100 lb" en lb y "45,4 kg" en kg; quitar; Añadir desactivado con 20; descartar cambios sí/no). Ampliar `rutina_screen_test.dart`: tocar un día abre su pantalla con la semana y el día correctos.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** `flutter run` en Android o iOS, con el móvil en español y la unidad de peso en **lb**.
    1. Crea una rutina **Mensual** que empiece este lunes. Toca **Lunes**: se abre "Lunes · Semana 1".
    2. Escribe el nombre "Pecho y tríceps". Toca **Añadir ejercicio**, elige "Press de banca" y acepta: aparece "3 × 10". Tócalo y pon 4 series, 8 repeticiones y 100 de peso: aparece "4 × 8 · 100 lb".
    3. Añade otros dos ejercicios, reordénalos arrastrando y quita uno. Prueba los errores del diálogo (0 series, 101 repeticiones, peso "abc").
    4. Vuelve atrás sin guardar: sale "¿Descartar los cambios?"; cancela y toca **Guardar**. El lunes muestra "Pecho y tríceps · 2 ejercicios".
    5. Elige la **Semana 2** y toca **Copiar la semana anterior**: el lunes de la semana 2 es igual. Ábrelo y cambia el peso a 110. Vuelve a copiar: sale la confirmación "Se sustituirá lo que hay en la semana 2.".
    6. En **Ajustes**, cambia a **kg**: el ejercicio muestra "45,4 kg".
    7. Crea en **Ejercicios** un propio, añádelo a un día de la rutina y luego bórralo desde el catálogo: el diálogo avisa de que está en uso, desaparece del catálogo y la rutina lo sigue mostrando.
    8. Repite un recorrido corto (pasos 1, 2 y 4) en **portugués** y en **inglés**: los días, "Semana", "Descanso" y los textos del diálogo salen en su idioma.

    Por qué: es el cierre de la spec, y el arrastre, el selector, los diálogos y el cambio de unidad en el móvil solo se comprueban de verdad a mano.
