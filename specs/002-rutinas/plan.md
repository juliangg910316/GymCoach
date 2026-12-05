# Plan — Spec 002: Rutinas
Estado: aprobada

Spec: `specs/002-rutinas/spec.md` (aprobada el 2026-12-04).

## 1. Qué existe ya

De la spec 001 (implementada) se reutiliza:
- **Esqueleto**: `Result<T>`, DI (`config/dependencies.dart`), router con rutas nombradas, `AppDatabase` (drift, `schemaVersion = 1`, esquema v1 en `drift_schemas/`), l10n es/pt/en, tema, `EstadoVacio` y `EstadoError`.
- **Catálogo**: `EjercicioRepository` (`listar()` sin archivados), `EjerciciosCubit` + `catalogoVisible` (búsqueda, filtro y agrupación) y `textos_dominio.dart`. El selector de ejercicios (RF-14) reutiliza esta lógica.
- **Unidades**: `leerNumero`, `aKg`, `desdeKg`, `formatearPeso` y `PreferenciasRepository` (RF-18).
- **Validación de nombres**: `ErrorNombre` y el límite de 40 caracteres visibles (`characters`).
- **Navegación principal**: `HomeScreen` con `NavigationBar` + `IndexedStack`; al seleccionar una pestaña se llama a `cargar()` de su Cubit.
- **Ejercicio en uso**: `EjercicioRepositoryDrift._usado()` existe pero devuelve siempre `false` (decisión D-7 de la 001). Esta spec lo completa (RF-27).

Nada de rutinas existe todavía. Supabase y la Edge Function: **sin cambios**.

## 2. Dependencias

**Ninguna nueva.** El test de migración usa `drift_dev` (ya es dependencia de desarrollo) y su `SchemaVerifier`.

## 3. Archivos y responsabilidades

### Domain (`lib/domain/`, puro, sin Flutter ni drift)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `models/rutina.dart` | `enum TipoRutina { semanal(1), mensual(4) }` con `semanas`. `@freezed Rutina { id, nombre, tipo, fechaInicio, dias }`, `@freezed DiaRutina { id?, semana, diaSemana (1 = lunes … 7 = domingo), nombre?, ejercicios }`, `@freezed EjercicioPlanificado { ejercicio (Ejercicio), series, repsObjetivo, pesoObjetivoKg? }`. Solo los días de entrenamiento están en `dias`; el resto es descanso. Método `Rutina.dia(semana, diaSemana)` → `DiaRutina` (vacío si es descanso) | RF-3, RF-13 |
| `fechas.dart` | `soloFecha(DateTime)` (fecha local sin hora), `lunesDe(fecha)`, `diasEntre(a, b)` (cuenta días con fechas UTC para no depender del cambio de hora), `aTextoIso(fecha)` / `desdeTextoIso(texto)` (`yyyy-MM-dd`) | RF-4–RF-6, RF-8 |
| `ciclo.dart` | `semanaDelCiclo(inicio, tipo, hoy)` → `int?`; `haEmpezado(inicio, hoy)`; `fechaInicioPorDefecto(hoy)`; `ultimoLunesPermitido(hoy)`; `esFechaInicioValida(fecha, hoy)`; `semanaInicialDelSelector(rutina, hoy)` | RF-4–RF-8, RF-12 |
| `validaciones_rutina.dart` | `validarNombreRutina(texto)` → `ErrorNombre?` (vacío / largo); `limpiarNombreDia(texto)` → `String?` (`null` si vacío) o error de longitud; `leerEntero(texto, min, max)` → `int?`; `validarEjercicioPlanificado(seriesTexto, repsTexto, pesoTexto, unidad)` → `ValidacionPlanificado` (sealed: `Valido(series, reps, pesoKg?)` o `ConErrores(errorSeries, errorReps, errorPeso)`); `maxEjerciciosPorDia = 20`; `pesoObjetivoMaximo = 1000` | RF-9, RF-13, RF-17–RF-19 |
| `copiar_semana.dart` | `semanaTieneEntrenamiento(dias, semana)`; `copiarSemana(dias, origen, destino)` → los días de `destino` copiados de `origen` (sin ids) | RF-22, RF-23 |

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `data/services/database/app_database.dart` | Tablas nuevas `rutinas`, `dias_rutina` y `ejercicios_planificados` (§7); `schemaVersion = 2`; `onUpgrade` de 1 → 2 | RNF-3 |
| `data/repositories/rutina_repository.dart` | Contrato: `obtener()` → `Rutina?`; `crear(nombre, tipo, fechaInicio)` (sustituye a la actual en la misma transacción); `editar(nombre, fechaInicio)`; `guardarDia(semana, diaSemana, nombre?, ejercicios)`; `copiarSemanaAnterior(semana)`; `borrar()` | RF-7–RF-12, RF-20, RF-23–RF-26 |
| `data/repositories/rutina_repository_drift.dart` | Implementación. Convierte filas ↔ dominio, incluidos los ejercicios archivados de la rutina (RF-27). Guarda la fecha como texto `yyyy-MM-dd`. `guardarDia` conserva el `id` del día si ya existe (D-2), sustituye sus ejercicios en orden y elimina la fila si queda sin ejercicios. `copiarSemanaAnterior` usa `copiarSemana` del dominio y aplica `guardarDia` a los 7 días en una transacción | ídem |
| `data/repositories/ejercicio_repository_drift.dart` (modifica) | `_usado(id)`: `true` si hay alguna fila en `ejercicios_planificados` con ese ejercicio | RF-27 (y RF-23 de la 001) |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/home/widgets/home_screen.dart` (modifica) | Tres pestañas: **Rutina** (índice 0, inicial), Ejercicios y Ajustes; recarga del Cubit al elegir pestaña | RF-1 |
| `ui/rutina/view_model/rutina_state.dart` + `rutina_cubit.dart` | Estado: `status`, `rutina?`, `semanaElegida`, `semanaHoy?`, `diaHoy?`, `haEmpezado`, `fallo?` (copiar/borrar). Métodos: `cargar()`, `elegirSemana(n)`, `copiarSemanaAnterior()`, `borrar()`. Recibe el reloj `DateTime Function() ahora` (por defecto `DateTime.now`) y llama a `ciclo.dart` con `soloFecha(ahora())` | RF-2–RF-6, RF-22–RF-26, RF-29 |
| `ui/rutina/widgets/rutina_screen.dart` | Sin rutina: `EstadoVacio` + **Crear rutina**. Con rutina: nombre y tipo, aviso "Empieza el…" (RF-6), selector de semana con `ChoiceChip` 1–4 (icono + texto "Hoy" en la semana del ciclo, no solo color), 7 `ListTile` (día, nombre o Descanso, nº de ejercicios con plural ICU, etiqueta **Hoy**), botón **Copiar la semana anterior** y menú `PopupMenuButton` (Editar / Nueva / Borrar) con sus diálogos de confirmación. Al volver de otra pantalla, `cargar()` | RF-2–RF-6, RF-11, RF-22–RF-25 |
| `ui/rutina_form/view_model/rutina_form_state.dart` + `rutina_form_cubit.dart` | `cargar(editar)`, `cambiarNombre`, `cambiarTipo`, `cambiarFechaInicio`, `guardar()` (valida con el dominio y llama a `crear` o `editar`). Recibe el reloj | RF-7–RF-12, RF-24, RF-29 |
| `ui/rutina_form/widgets/rutina_form_screen.dart` | Campos Nombre, Tipo (`SegmentedButton`, deshabilitado al editar) y Fecha de inicio (`showDatePicker` con `selectableDayPredicate` = solo lunes, `lastDate` = `ultimoLunesPermitido(hoy)`); **Guardar** | RF-7–RF-11 |
| `ui/dia_rutina/view_model/dia_rutina_state.dart` + `dia_rutina_cubit.dart` | Estado: `status`, `tipo`, `semana`, `diaSemana`, `nombre`, `ejercicios`, `unidadPeso`, `hayCambios`, `errorNombre?`, `fallo?`. Métodos: `cargar(semana, dia)` (rutina + preferencias), `cambiarNombre`, `validarEjercicio(series, reps, peso)` → `ValidacionPlanificado` (delegando en el dominio), `anadir(ejercicio, valido)`, `editar(indice, valido)`, `quitar(indice)`, `mover(desde, hasta)`, `guardar()` | RF-13, RF-15–RF-21, RF-29 |
| `ui/dia_rutina/widgets/dia_rutina_screen.dart` | Título "{día} · Semana {n}" (o solo "{día}" si es semanal); campo de nombre; `ReorderableListView` con el resumen "{series} × {reps} · {peso}" (peso con `formatearPeso`), botón de quitar y tocar para editar; **Añadir ejercicio** (desactivado con 20); **Guardar**; `PopScope` que pregunta "¿Descartar los cambios?" si `hayCambios` | RF-13, RF-15–RF-21 |
| `ui/dia_rutina/widgets/dialogo_ejercicio_planificado.dart` | Diálogo con Series, Repeticiones y Peso objetivo (con el símbolo de la unidad). Valores iniciales 3 / 10 / vacío; al aceptar pide la validación al Cubit y pinta los errores | RF-15–RF-18 |
| `ui/ejercicios/widgets/catalogo_ejercicios.dart` (nuevo, extraído) | Buscador + filtro + lista del catálogo, extraídos de `EjerciciosScreen` sin cambiar su comportamiento. Recibe `onEjercicio(Ejercicio)` y si muestra la etiqueta Propio | RF-14 |
| `ui/ejercicios/widgets/ejercicios_screen.dart` (modifica) | Usa `CatalogoEjercicios` (refactor sin cambio de comportamiento; sus tests de la 001 deben seguir pasando) | — |
| `ui/selector_ejercicio/widgets/selector_ejercicio_screen.dart` | Pantalla "Elegir ejercicio" con `CatalogoEjercicios`; tocar un ejercicio (predefinido o propio) hace `pop(ejercicio)` | RF-14, RF-28 |
| `utils/formatters.dart` (modifica) | `formatearFechaLarga(fecha, locale)`: `lunes 8 de diciembre` / `segunda-feira, 8 de dezembro` / `Monday, December 8` (patrón por idioma); `formatearFecha(fecha, locale)` con año para el campo del formulario | RF-6, RF-7 |
| `ui/core/ui/textos_dominio.dart` (modifica) | `nombreDiaSemana(l10n, diaSemana)` y `nombreTipoRutina(l10n, tipo)` | RF-3, RF-13 |

### Rutas y DI
- `RouteNames`: `rutinaForm = '/rutina/formulario'` (argumento `bool editar`), `diaRutina = '/rutina/dia'` (argumento `({int semana, int diaSemana})`), `selectorEjercicio = '/ejercicio/elegir'` (devuelve `Ejercicio?`).
- `AppRouter`: `RutinaCubit` se añade al `MultiBlocProvider` de `home`; las tres rutas nuevas crean su Cubit (`RutinaFormCubit`, `DiaRutinaCubit`, y `EjerciciosCubit` nuevo para el selector).
- `setupDependencies`: `RutinaRepository` → `RutinaRepositoryDrift` (lazy singleton); `RutinaCubit`, `RutinaFormCubit` y `DiaRutinaCubit` (factories). El reloj usa el valor por defecto `DateTime.now` (solo los tests lo sustituyen).

## 4. Algoritmos (pseudocódigo)

### 4.1 Fechas y ciclo (`fechas.dart`, `ciclo.dart`)
```
soloFecha(t) = DateTime(t.year, t.month, t.day)                 // local, sin hora
diasEntre(a, b) = DateTime.utc(b.y, b.m, b.d).difference(DateTime.utc(a.y, a.m, a.d)).inDays
lunesDe(f) = soloFecha(f) - (f.weekday - 1) días                // domingo → lunes anterior

haEmpezado(inicio, hoy) = diasEntre(inicio, hoy) >= 0
semanaDelCiclo(inicio, tipo, hoy):
   d = diasEntre(inicio, hoy); si d < 0 → null
   devolver (d ~/ 7) mod tipo.semanas + 1
      // inicio 2025-12-29, hoy 2026-01-22 → d = 24 → 3 → 3 mod 4 + 1 = 4
      // 5 semanas después → 5 mod 4 + 1 = 2

fechaInicioPorDefecto(hoy) = lunesDe(hoy)
ultimoLunesPermitido(hoy) = lunesDe(hoy) + 7 días
esFechaInicioValida(f, hoy) = f.weekday == lunes y diasEntre(f, ultimoLunesPermitido(hoy)) >= 0
semanaInicialDelSelector(rutina, hoy) = semanaDelCiclo(...) ?? 1
diaHoy = haEmpezado ? hoy.weekday : null
```

### 4.2 Validación de un ejercicio planificado (`validaciones_rutina.dart`)
```
leerEntero(t, min, max): t.trim() debe ser ^\d+$ y min <= n <= max; si no → null
validarEjercicioPlanificado(s, r, p, unidad):
   series = leerEntero(s, 1, 10)       → si null: errorSeries
   reps   = leerEntero(r, 1, 100)      → si null: errorReps
   si p.trim() vacío → pesoKg = null
   si no: v = leerNumero(p) (spec 001); si v == null o v > 1000 → errorPeso
          si no → pesoKg = aKg(v, unidad)        // 100 lb → 45,36
   devolver ConErrores(...) si hay alguno; si no Valido(series, reps, pesoKg)
```

### 4.3 Guardar un día (repositorio, en transacción)
```
guardarDia(semana, dia, nombre, ejercicios):
   fila = día de la rutina con (semana, dia)
   si ejercicios vacío: si fila existe → borrarla (cascada a sus ejercicios); fin      // descanso, sin nombre (RF-20)
   si fila no existe → insertar (rutinaId, semana, dia, nombre) ; si existe → actualizar nombre (mismo id, D-2)
   borrar ejercicios_planificados del día; insertar los nuevos con orden = 0..n-1
```

### 4.4 Copiar la semana anterior
```
cubit.copiarSemanaAnterior():                     // la pantalla ya ha pedido confirmación si hacía falta (RF-23)
   repo.copiarSemanaAnterior(semanaElegida) → Ok: cargar() · Error: fallo = copiar
repo.copiarSemanaAnterior(n) en transacción:
   nuevos = copiarSemana(rutina.dias, origen: n-1, destino: n)
   para dia en 1..7: guardarDia(n, dia, nuevos[dia]?.nombre, nuevos[dia]?.ejercicios ?? [])
pantalla: botón activo si mensual, n ∈ {2,3,4} y semanaTieneEntrenamiento(dias, n-1)
          si semanaTieneEntrenamiento(dias, n) → diálogo "Se sustituirá lo que hay en la semana {n}."
```

### 4.5 Sustituir y borrar
```
repo.crear(nombre, tipo, inicio) en transacción: borrar rutina actual (cascada: días y ejercicios) → insertar la nueva
repo.borrar(): borrar la rutina (cascada)
// No se tocan ejercicios del catálogo (RF-26). Las sesiones (spec 003) tendrán su propia regla al borrar días.
pantalla "Nueva rutina": confirmación (RF-24) → pushNamed(rutinaForm, editar: false); si se cancela no se llama a crear
```

### 4.6 Ejercicio en uso
```
EjercicioRepositoryDrift._usado(id) = existe ejercicios_planificados donde ejercicio_id = id
```

### 4.7 Edición del día en memoria (Cubit)
```
cargar(semana, dia): rutina + preferencias → nombre, ejercicios, unidad; hayCambios = false
anadir / editar / quitar / mover / cambiarNombre → nueva lista; hayCambios = true
guardar(): nombre = limpiarNombreDia(nombre) (error si > 40) → repo.guardarDia(...)
           Ok → status = guardado (la pantalla hace pop) · Error → fallo = guardar, se conserva todo (RF-29)
```

## 5. Interfaz

- **HomeScreen**: `[Rutina, Ejercicios, Ajustes]` con iconos `event_note`, `fitness_center` y `settings`; índice inicial 0.
- **RutinaScreen** (pestaña): `BlocBuilder` por `status` (`loading` → indicador, `error` → `EstadoError`, `ready` sin rutina → `EstadoVacio` + `FilledButton` **Crear rutina**). El menú y los diálogos viven en la pantalla; el Cubit solo ejecuta. Los fallos se muestran en un `SnackBar` (`BlocListener`).
- **RutinaFormScreen** (`/rutina/formulario`): pantalla completa. Al guardar → `pop`; la pestaña recarga al volver.
- **DiaRutinaScreen** (`/rutina/dia`): pantalla completa. **Añadir ejercicio** → `await pushNamed(selectorEjercicio)` → si devuelve un ejercicio, abre `DialogoEjercicioPlanificado` → `anadir`. RNF-4: Añadir (1) → tocar el ejercicio (2) → Aceptar (3).
- **SelectorEjercicioScreen** (`/ejercicio/elegir`): `CatalogoEjercicios` con su propio `EjerciciosCubit` (sin archivados, RF-28).
- Fechas y días con el idioma activo: `formatearFechaLarga` / `formatearFecha` y `nombreDiaSemana`.

## 6. Textos nuevos en los ARB (es, pt, en)

Los de la tabla de la spec, con estas claves:
- Pestaña y estado vacío: `navRutina`, `rutinaSinRutina`, `rutinaCrear`.
- Menú y diálogos: `rutinaMenuEditar`, `rutinaMenuNueva`, `rutinaMenuBorrar`, `rutinaConfirmarNueva({nombre})`, `rutinaConfirmarBorrar({nombre})`, `rutinaCopiarSemana`, `rutinaConfirmarCopia({n})`, `comunDescartarCambios`, `comunDescartar`, `comunAceptar`.
- Vista: `rutinaTipoSemanal`, `rutinaTipoMensual`, `rutinaSemana({n})`, `rutinaHoy`, `rutinaEmpieza({fecha})` (fecha como `String` ya formateada), `rutinaDescanso`, `rutinaNumEjercicios({n})` (plural ICU).
- Días: `diaLunes` … `diaDomingo` (con mayúscula inicial: Lunes / Segunda-feira / Monday).
- Formulario de rutina: `rutinaFormTituloNueva`, `rutinaFormTituloEditar`, `rutinaFormNombre`, `rutinaFormTipo`, `rutinaFormFechaInicio`.
- Día: `diaRutinaTitulo({dia}, {n})`, `diaRutinaNombre`, `diaRutinaAnadir`, `diaRutinaSeries`, `diaRutinaReps`, `diaRutinaPeso`, `diaRutinaResumen({series}, {reps})`, `diaRutinaResumenConPeso({series}, {reps}, {peso})`, `diaRutinaErrorSeries`, `diaRutinaErrorReps`, `diaRutinaErrorPeso`, `diaRutinaQuitar`.
- Selector: `selectorEjercicioTitulo`: "Elegir ejercicio" / "Escolher exercício" / "Choose exercise" (**nuevo, no estaba en la spec; revísalo**).
- Errores: se reutilizan `comunErrorGuardar`, `comunErrorBorrar`, `comunErrorCargar` y `comunReintentar`. **Nuevo:** `rutinaErrorCopiar`: "No se pudo copiar la semana. Inténtalo de nuevo." / "Não foi possível copiar a semana. Tente novamente." / "Couldn't copy the week. Please try again." (**revísalo**).

## 7. Base de datos (drift)

`schemaVersion`: **1 → 2**. Tablas nuevas (las de la 001 no cambian):

- **`rutinas`** (`RutinaRow`): `id` (autoincrement), `nombre` (texto), `tipo` (`textEnum<TipoRutina>`), `fecha_inicio` (texto `yyyy-MM-dd`). La regla "una sola rutina" la garantiza el repositorio (`crear` borra la anterior en la misma transacción).
- **`dias_rutina`** (`DiaRutinaRow`): `id` (autoincrement), `rutina_id` (→ `rutinas.id`, `ON DELETE CASCADE`), `semana` (entero, `CHECK 1–4`), `dia_semana` (entero, `CHECK 1–7`), `nombre` (texto, nullable). `UNIQUE (rutina_id, semana, dia_semana)`. Solo existen filas para los días de entrenamiento.
- **`ejercicios_planificados`** (`EjercicioPlanificadoRow`): `id`, `dia_rutina_id` (→ `dias_rutina.id`, `ON DELETE CASCADE`), `ejercicio_id` (→ `ejercicios.id`, sin cascada: un ejercicio en uso se archiva, nunca se elimina), `orden` (entero), `series` (`CHECK 1–10`), `reps_objetivo` (`CHECK 1–100`), `peso_objetivo_kg` (real, nullable, `CHECK >= 0`).

**Migración** (`onUpgrade`): `if (from < 2) { createTable(rutinas); createTable(diasRutina); createTable(ejerciciosPlanificados); }`. No toca `ejercicios` ni `preferencias`.

**Esquema y test de migración**: `drift_dev schema dump` → `drift_schemas/drift_schema_v2.json`; `drift_dev schema generate drift_schemas/ test/generated_migrations/` (código generado, no se edita a mano). El test usa `SchemaVerifier` para migrar de v1 a v2 con datos (un ejercicio propio, uno archivado y las preferencias en lb/in) y comprueba que siguen ahí y que el esquema resultante coincide con el v2.

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/fechas_test.dart` | `soloFecha`, `lunesDe` (lunes, miércoles, domingo → lunes anterior, cambio de mes y de año), `diasEntre` con cambio de hora (29 de marzo de 2026, en hora local), ida y vuelta `yyyy-MM-dd` | RF-4–RF-8 |
| `test/domain/ciclo_test.dart` | Semanal siempre 1; mensual con los ejemplos de la spec (2025-12-29 → 2026-01-22 = semana 4; 5 semanas → 2); antes del inicio → `null` y `haEmpezado = false`; domingo; fecha por defecto; último lunes permitido; fecha válida e inválida (martes, lunes de dentro de dos semanas); semana inicial del selector | RF-4–RF-8, RF-12 |
| `test/domain/validaciones_rutina_test.dart` | Nombre de rutina vacío / 40 / 41; nombre de día opcional (vacío → `null`, solo espacios → `null`, 41 → error); series 0/1/10/11/"a"/"2,5"; reps 0/1/100/101; peso vacío, 0, `100` en lb → 45,36, `22,5`, `1000`, `1000,01`, `-5`, `abc`; varios errores a la vez | RF-9, RF-13, RF-17, RF-18 |
| `test/domain/copiar_semana_test.dart` | Copia nombres, ejercicios, orden y valores; destino con contenido se sustituye; origen vacío → destino vacío; `semanaTieneEntrenamiento` | RF-22, RF-23 |
| `test/data/services/database/migracion_test.dart` | v1 → v2 conserva ejercicios propios (también archivados) y preferencias; el esquema coincide con el v2 | RNF-3 |
| `test/data/repositories/rutina_repository_drift_test.dart` (BD en memoria) | Sin rutina → `null`; crear; crear de nuevo sustituye (una sola rutina, días anteriores eliminados); editar nombre y fecha sin tocar los días; `guardarDia` (orden, peso nulo, mismo `id` al re-guardar, día vacío elimina la fila y el nombre); copiar semana anterior; borrar (cascada) sin tocar el catálogo; un ejercicio archivado se devuelve en la rutina; errores → `Result.error` | RF-7, RF-10, RF-12, RF-20, RF-23–RF-27, RF-29 |
| `test/data/repositories/ejercicio_repository_drift_test.dart` (amplía) | **Un propio usado en la rutina se archiva al borrarlo** y la rutina lo sigue mostrando; sin uso se elimina | RF-27, RF-23 de la 001 |
| `test/ui/rutina/view_model/rutina_cubit_test.dart` (reloj fijo, fakes) | Sin rutina; con rutina semanal y mensual; semana inicial = semana de hoy; antes del inicio; `elegirSemana`; copiar (Ok y error); borrar (Ok y error); error de carga | RF-2–RF-6, RF-22–RF-26, RF-29 |
| `test/ui/rutina_form/view_model/rutina_form_cubit_test.dart` | Valores por defecto (Semanal, lunes de esta semana); errores de nombre; crear; editar (tipo fijo); error al guardar conserva los datos | RF-7–RF-12, RF-29 |
| `test/ui/dia_rutina/view_model/dia_rutina_cubit_test.dart` | Cargar día de entrenamiento y de descanso; añadir con 3×10; editar, quitar y mover; `hayCambios`; límite de 20; `validarEjercicio` en lb; guardar; guardar vacío; error al guardar conserva la lista | RF-13, RF-15–RF-21, RF-29 |
| `test/ui/rutina/widgets/rutina_screen_test.dart` | Estado vacío + Crear (es); 7 días con Descanso / nombre / "{n} ejercicios" (pt); marcas "Hoy"; "Empieza el…"; selector solo si es mensual; Copiar desactivado sin semana anterior y con confirmación si el destino tiene contenido; diálogos de Nueva y Borrar con el nombre | RF-2–RF-6, RF-22–RF-25 |
| `test/ui/rutina_form/widgets/rutina_form_screen_test.dart` | Campos y valores por defecto; tipo deshabilitado al editar; errores junto al campo; guardar cierra | RF-7–RF-11 |
| `test/ui/dia_rutina/widgets/dia_rutina_screen_test.dart` | Título del día; añadir desde un selector de prueba (3 toques) y ver "3 × 10"; diálogo con errores; peso en lb ("100 lb") y en kg; quitar; Añadir desactivado con 20; "¿Descartar los cambios?" al volver con cambios, y sin pregunta si no los hay | RF-13, RF-15–RF-21, RNF-4 |
| `test/ui/selector_ejercicio/widgets/selector_ejercicio_screen_test.dart` | Muestra el catálogo sin archivados, busca, y tocar un ejercicio lo devuelve | RF-14, RF-28 |
| `test/ui/home/widgets/home_screen_test.dart` (amplía) | Tres pestañas, empieza en Rutina | RF-1 |
| `test/utils/formatters_test.dart` (amplía) | `formatearFechaLarga` en es/pt/en (`lunes 8 de diciembre`, `segunda-feira, 8 de dezembro`, `Monday, December 8`) | RF-6 |
| `test/ui/core/ui/textos_dominio_test.dart` (amplía) | Los 7 días y los 2 tipos tienen nombre en los tres idiomas | RF-3 |

Los tests de la 001 deben seguir pasando tras el refactor de `CatalogoEjercicios`. Fakes nuevos: `test/fakes/fake_rutina_repository.dart`. Reloj fijo en Cubits: `ahora: () => DateTime(2026, 1, 22, 10)`.

## 10. Decisiones (con la alternativa descartada)

- **D-1. Solo se guardan los días de entrenamiento**; los de descanso no tienen fila. *Descartado:* crear siempre 7 × 4 filas. Ocuparía filas vacías y obligaría a distinguir entre "descanso" y "sin rellenar".
- **D-2. El `id` de un día se conserva al editarlo**, actualizando la fila en vez de borrarla y crearla de nuevo. Así las sesiones de la spec 003 podrán apuntar a un día estable. *Descartado:* borrar e insertar en cada guardado, que es más sencillo pero rompería esas referencias.
- **D-3. `crear` sustituye a la rutina actual en una sola transacción.** Así nunca hay dos rutinas, y si falla se conserva la anterior. *Descartado:* borrar primero y crear después en pasos separados.
- **D-4. La fecha de inicio se guarda como texto `yyyy-MM-dd`.** *Descartado:* columna `DateTime` de drift, que guarda una marca de tiempo y mezcla zona horaria y hora.
- **D-5. Los días de la semana van en los ARB** (`diaLunes`…), con mayúscula inicial. *Descartado:* `DateFormat.EEEE`, que en es y pt devuelve minúscula (`lunes`, `segunda-feira`) y no se puede revisar en la tabla de textos.
- **D-6. El formato de "Empieza el…" usa un patrón por idioma** en `formatters.dart` para coincidir con la spec (`lunes 8 de diciembre`). *Descartado:* placeholder `DateTime` del ARB, porque gen-l10n solo admite un formato para los tres idiomas.
- **D-7. La edición del día vive en el Cubit hasta Guardar** (RF-20/RF-21). Por eso quitar un ejercicio no pide confirmación: no se borra nada guardado hasta Guardar.
- **D-8. El diálogo del ejercicio planificado no valida por su cuenta**: pide la validación al Cubit, que delega en `validarEjercicioPlanificado`. Se respeta "validaciones en `domain/`". *Descartado:* `validator:` en el formulario.
- **D-9. Se extrae `CatalogoEjercicios`** de `EjerciciosScreen` para reutilizarlo en el selector. Es un refactor sin cambio de comportamiento; lo protegen los tests de la 001. *Descartado:* duplicar el buscador, el filtro y la lista.
- **D-10. Reordenar con `ReorderableListView`** (arrastrar desde el asa). *Descartado:* botones de subir y bajar, que suman dos botones por fila.
- **D-11. Test de migración con `SchemaVerifier`** de `drift_dev`, sin dependencia nueva. Se guarda el esquema v2 y el código generado de los esquemas en `test/generated_migrations/`.
- **D-12. Al borrar o sustituir la rutina, sus días se eliminan en cascada.** Qué pasa con las sesiones que apunten a esos días se decide en la spec 003 (la spec 002 solo garantiza que no se borra ningún entrenamiento; hoy no existen).

## 11. Verificación

**Cubierto por tests:** todas las reglas de fechas, ciclo, validación y copia (con el reloj fijo); la migración con datos; los repositorios, incluido el archivado real (pendiente de la 001); los Cubits; y lo esencial de cada pantalla en es y pt, con kg y lb.

**Lo que debe probar el autor a mano** (de aquí salen los ⏸):
1. **Tras la migración y la pestaña Rutina, con datos reales:** instalar la nueva versión **encima** de la actual, sin desinstalar. "Remo T" (u otro propio) y las unidades elegidas siguen ahí. La app abre en la pestaña Rutina con el estado vacío. Crear una rutina mensual con fecha de inicio en un lunes pasado: se ven la semana del ciclo y el día de hoy marcados. *Por qué:* es la primera migración con datos reales del dispositivo, y conviene confirmarla antes de construir encima.
2. **Al final:** rellenar la semana 1 (añadir, editar, reordenar y quitar ejercicios; peso en lb), copiarla a la 2 y ajustar pesos. Comprobar "¿Descartar los cambios?". Editar la fecha de inicio y ver cómo cambia la semana de hoy. Borrar desde el catálogo un ejercicio propio usado en la rutina: sale el aviso de "en uso" y la rutina lo sigue mostrando. Nueva rutina (y cancelar). Borrar rutina. Todo en es, pt y en. *Por qué:* son flujos con varias pantallas, diálogos, arrastre y selector de fecha que los tests solo cubren por partes.

Antes de cada ⏸: `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## 12. Cobertura de requisitos

| Requisito | Dónde se cumple |
| --- | --- |
| RF-1 | `HomeScreen` |
| RF-2–RF-6 | `ciclo.dart`, `fechas.dart`, `RutinaCubit`, `RutinaScreen`, `formatearFechaLarga` |
| RF-7–RF-12 | `validaciones_rutina.dart`, `ciclo.dart`, `RutinaFormCubit`, `RutinaFormScreen`, `RutinaRepository.crear/editar` |
| RF-13–RF-21 | `validaciones_rutina.dart`, `DiaRutinaCubit`, `DiaRutinaScreen`, `DialogoEjercicioPlanificado`, `SelectorEjercicioScreen`, `RutinaRepository.guardarDia`, unidades de la 001 |
| RF-22, RF-23 | `copiar_semana.dart`, `RutinaRepository.copiarSemanaAnterior`, `RutinaScreen` |
| RF-24–RF-26 | `RutinaRepository.crear/borrar` (transacción y cascada), diálogos de `RutinaScreen` |
| RF-27, RF-28 | `EjercicioRepositoryDrift._usado`, `EjercicioRepository.listar` (sin archivados) |
| RF-29, RC-1 | `Result<T>`, `fallo` en los estados, `SnackBar`, `EstadoError` |
| RNF-1 | Solo drift local |
| RNF-2 | Tests de §9 con reloj fijo |
| RNF-3 | Migración v1 → v2 + test con `SchemaVerifier` |
| RNF-4 | Flujo Añadir → elegir → Aceptar (test de widget) |
| RC-2 | `EstadoVacio` sin rutina (RF-2) |
| RC-3 | ARB es/pt/en, fechas y días por idioma |
| RC-4 | Peso objetivo en kg o lb con `leerNumero`, `aKg` y `formatearPeso` |
| RC-5 | Confirmaciones de Nueva, Borrar, Copiar y Descartar |
| RC-6 | No aplica |
