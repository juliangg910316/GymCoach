# Plan — Spec 003: Entrenamientos
Estado: aprobada

Spec: `specs/003-entrenamientos/spec.md` (aprobada el 2026-12-05).

## 1. Qué existe ya

De las specs 001 y 002 (implementadas) se reutiliza:
- **Esqueleto**: `Result<T>`, DI, router, `AppDatabase` (drift, `schemaVersion = 3`, esquemas v1–v3 en `drift_schemas/`), l10n es/pt/en con `IdiomaCubit`, `EstadoVacio` y `EstadoError`.
- **Rutina**: `Rutina`, `DiaRutina` (`esDescanso`), `EjercicioPlanificado`, `Rutina.dia(semana, diaSemana)`, `RutinaRepository.obtener()`, y `ciclo.dart` (`semanaDelCiclo`, que acepta cualquier fecha como "hoy"). Con esto se calcula **lo previsto** para cualquier fecha (RF-2, RF-7, RF-8).
- **Fechas**: `soloFecha`, `sumarDias`, `diasEntre`, `aTextoIso` y `desdeTextoIso` (RF-3, RF-4).
- **Validaciones y unidades**: `leerEntero`, `leerNumero`, `aKg`, `pesoObjetivoMaximo = 1000`, `maxEjerciciosPorDia = 20`, `formatearPeso`, `formatearPesoEditable` y `formatearFechaLarga` (RF-15–RF-17, RF-20).
- **Selector de ejercicios**: la ruta `selectorEjercicio`, que devuelve un `Ejercicio` del catálogo sin archivados (RF-20). `nombreEjercicio` resuelve los nombres de los archivados (casos límite).
- **Pestañas**: `HomeScreen` con `NavigationBar` + `IndexedStack`, que recarga el Cubit de la pestaña elegida.
- **Ejercicio en uso**: `EjercicioRepositoryDrift._usado()` consulta la rutina; esta spec le añade los entrenamientos (RF-27).
- **Textos**: `diaRutinaAnadir` ("Añadir ejercicio"), `diaRutinaErrorReps` ("Entre 1 y 100"), `diaRutinaErrorPeso` ("Peso no válido"), `comunErrorGuardar`, `comunErrorCargar`, `comunReintentar`, `comunCancelar` y `rutinaSemana({n})`.

Nada de entrenamientos existe todavía. Supabase y la Edge Function: **sin cambios**.

## 2. Dependencias

**Ninguna nueva.**

**Decisión del autor ("Pregunta antes" de `AGENTS.md`):** el plan **añade tres tablas de drift** (§7), con su migración v3 → v4. Aprobar el plan aprueba ese cambio.

## 3. Archivos y responsabilidades

### Domain (`lib/domain/`, puro, sin Flutter ni drift)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `models/entrenamiento.dart` | `@freezed Serie { double? pesoKg, int reps, bool hecha }`, donde `pesoKg == null` es "sin escribir" (D-4). `@freezed EjercicioRealizado { Ejercicio ejercicio, List<Serie> series }`. `@freezed Entrenamiento { DateTime dia, List<EjercicioRealizado> ejercicios }`. `@freezed UltimaVez { DateTime dia, List<Serie> series }` | RF-7, RF-11, RF-24 |
| `entrenamiento_del_dia.dart` | `previstoPara(Rutina? rutina, DateTime dia)` → `DiaRutina?`: `null` sin rutina, si no había empezado o si es descanso. `desdePrevisto(DiaRutina)` → `List<EjercicioRealizado>`: N series sin hacer con las reps y el peso objetivo. `esDiaEntrenado(Entrenamiento?)`: alguna serie hecha. `serieNueva(List<Serie>)`: copia de la última sin hacer, o 10 reps sin peso. `seriesDeUltimaVez(Entrenamiento, ejercicioId)`: series hechas de todas sus apariciones, en orden. `puedeAvanzar(dia, hoy)`: `dia` anterior a `hoy`. `maxSeriesPorEjercicio = 10` | RF-2, RF-3, RF-6, RF-7, RF-8, RF-18, RF-24 |
| `validaciones_entrenamiento.dart` | `validarSerie(pesoTexto, repsTexto, unidad)` → `ValidacionSerie`, sellada: `SerieValida(pesoKg, reps)` (peso vacío → 0, RF-16) o `SerieConErrores(errorPeso, errorReps)`. Reutiliza `leerEntero`, `leerNumero`, `aKg` y `pesoObjetivoMaximo` | RF-15, RF-16, RF-17 |

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `data/services/database/app_database.dart` (modifica) | Tablas `entrenamientos`, `ejercicios_realizados` y `series` (§7); `schemaVersion = 4`; `onUpgrade` de 3 → 4 | RNF-4 |
| `data/repositories/entrenamiento_repository.dart` | Contrato: `obtener(DateTime dia)` → `Entrenamiento?` (`null` si no está guardado); `guardar(Entrenamiento)` sustituye todo lo de ese día; `ultimasVeces({required List<int> ejercicioIds, required DateTime antesDe})` → `Map<int, UltimaVez>` | RF-9, RF-10, RF-23–RF-26, RF-28 |
| `data/repositories/entrenamiento_repository_drift.dart` | Implementación (§4.3, §4.4). Convierte las filas a dominio con `ejercicioDesdeFila`, que admite archivados, y guarda `pesoKg ?? 0` (RF-16) | ídem |
| `data/repositories/ejercicio_repository_drift.dart` (modifica) | `_usado(id)`: también `true` si hay alguna fila en `ejercicios_realizados` con ese ejercicio | RF-27 |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/home/widgets/home_screen.dart` (modifica) | Cuatro pestañas: **Hoy** (índice 0, inicial), Rutina, Ejercicios y Ajustes; recarga al elegir pestaña (Hoy recarga **el mismo día**) | RF-1 |
| `ui/entrenamiento/view_model/entrenamiento_state.dart` + `entrenamiento_cubit.dart` | Estado y métodos en §4.5. Recibe `EntrenamientoRepository`, `RutinaRepository`, `PreferenciasRepository` y el reloj (`this._ahora = DateTime.now`) | RF-2–RF-30 |
| `ui/entrenamiento/widgets/entrenamiento_screen.dart` | Pestaña Hoy: cabecera (§5), estados vacío / error / cargando y lista de `_TarjetaEjercicio`; **Añadir ejercicio** (selector); `BlocListener` del fallo de guardado (`SnackBar`) | RF-1–RF-8, RF-20, RF-23, RF-29, RF-30 |
| `ui/entrenamiento/widgets/tarjeta_ejercicio.dart` | Una tarjeta por ejercicio: nombre, línea de la última vez, menú (**Quitar ejercicio**, con confirmación si tiene series hechas), filas `_FilaSerie` y **Añadir serie** (desactivado con 10). Recibe callbacks: no hace `context.read` dentro de filas que se reconstruyen (lección de la 002) | RF-11–RF-19, RF-22, RF-24 |
| `ui/entrenamiento/widgets/fila_serie.dart` | `StatefulWidget` con dos `TextEditingController` (peso con el teclado decimal, reps con el numérico), `Checkbox` **hecha** (desactivado con errores) y botón de quitar (solo si no está hecha). Llama al Cubit en cada cambio de texto | RF-11–RF-16, RF-19 |
| `utils/formatters.dart` (modifica) | `formatearFechaCorta(fecha, locale)`: `12 ene` / `12 de jan.` / `Jan 12` (`DateFormat.MMMd`) | RF-24 |

### Rutas y DI
- **Sin rutas nuevas**: la pestaña Hoy vive en `home`, y **Añadir ejercicio** usa la ruta `selectorEjercicio` que ya existe.
- `AppRouter`: `BlocProvider(create: (_) => getIt<EntrenamientoCubit>()..cargar())` en el `MultiBlocProvider` de `home`.
- `setupDependencies`: `EntrenamientoRepository` → `EntrenamientoRepositoryDrift` (lazy singleton) y `EntrenamientoCubit` (factory).

## 4. Algoritmos (pseudocódigo)

### 4.1 Lo previsto para una fecha (`entrenamiento_del_dia.dart`)
```
previstoPara(rutina, dia):
   si rutina == null → null
   semana = semanaDelCiclo(inicio: rutina.fechaInicio, tipo: rutina.tipo, hoy: dia)
   si semana == null → null                       // la rutina no había empezado
   d = rutina.dia(semana, dia.weekday)
   devolver d.esDescanso ? null : d

desdePrevisto(d) = [para p en d.ejercicios:
   EjercicioRealizado(p.ejercicio, series: N veces Serie(pesoKg: p.pesoObjetivoKg, reps: p.repsObjetivo, hecha: false))]

serieNueva(series) = series.isEmpty ? Serie(pesoKg: null, reps: 10, hecha: false)
                                    : series.last.copyWith(hecha: false)
esDiaEntrenado(e) = e != null y alguna serie de algún ejercicio hecha
puedeAvanzar(dia, hoy) = diasEntre(dia, hoy) > 0
```

### 4.2 Validar una serie (`validaciones_entrenamiento.dart`)
```
validarSerie(pesoTexto, repsTexto, unidad):
   reps = leerEntero(repsTexto, 1, 100)          → si null: errorReps ("Entre 1 y 100")
   si pesoTexto.trim() vacío → pesoKg = 0         // RF-16
   si no: v = leerNumero(pesoTexto); si v == null o v > 1000 → errorPeso ("Peso no válido")
          si no → pesoKg = aKg(v, unidad)         // "100" en lb → 45,36
   devolver SerieConErrores si hay alguno; si no SerieValida(pesoKg, reps)
```

### 4.3 Guardar el día (repositorio, en transacción)
```
guardar(e):
   fila = entrenamientos donde dia = aTextoIso(e.dia); si no existe → insertarla      // dia UNIQUE
   borrar ejercicios_realizados de fila (cascada a series)
   para (i, ej) en e.ejercicios: insertar (fila.id, ej.ejercicio.id, orden i)
      para (j, s) en ej.series: insertar (realizado.id, orden j, s.pesoKg ?? 0, s.reps, s.hecha)
// Un entrenamiento sin ejercicios conserva su fila: el día está guardado y vacío (RF-23, D-6)
```

### 4.4 La última vez (repositorio + dominio)
```
ultimasVeces(ids, antesDe):
   para cada id (son ≤ 20):
      dia = MAX(e.dia) de entrenamientos e, ejercicios_realizados r y series s
            donde r.ejercicio_id = id, s.hecha y e.dia < aTextoIso(antesDe)     // texto yyyy-MM-dd: se ordena bien
      si dia existe: e = obtener(dia); resultado[id] = UltimaVez(dia, seriesDeUltimaVez(e, id))
seriesDeUltimaVez(e, id) = [s para ej en e.ejercicios si ej.ejercicio.id == id, para s en ej.series si s.hecha]
```
El día se busca en SQL para no cargar todo el historial (D-5); qué series cuentan lo decide el dominio.

### 4.5 Cubit de la pestaña Hoy
```
Estado: status (cargando | listo | error), dia, hoy, previsto (DiaRutina?), tipoRutina?, semana?,
        guardado (bool), ejercicios (List<EjercicioRealizado>), claves (claves locales estables, D-8),
        ultimasVeces (Map<int, UltimaVez>), unidadPeso, errores (Map<(i, j), ErroresSerie>), falloGuardar

cargar(): hoy = soloFecha(ahora()); dia = (dia de antes) ?? hoy
   rutina, preferencias y e = obtener(dia)                  // cualquiera falla → status error (RF-29)
   previsto = previstoPara(rutina, dia)
   ejercicios = e?.ejercicios ?? (previsto ? desdePrevisto(previsto) : [])     // RF-7, RF-10
   guardado = e != null
   ultimasVeces = repo.ultimasVeces(ids de ejercicios, antesDe: dia)   // un fallo aquí no impide registrar: sin línea
irA(fecha): dia = fecha (como mucho hoy) → cargar()        // flechas, calendario y "Hoy" (RF-3–RF-5)

Cambios (todos terminan en _guardar(nuevos)):
   marcar(i, j, hecha): solo si no hay errores en (i, j) → la serie con hecha    // RF-12, RF-13, RF-15
   cambiarPeso(i, j, texto) / cambiarReps(i, j, texto):
      v = validarSerie(texto del campo, texto actual del otro campo, unidad)
      ConErrores → errores[(i, j)] = …; no guarda (RF-15)
      Valida → limpia errores[(i, j)]; serie con pesoKg/reps → _guardar
   anadirSerie(i): si < 10 → añade serieNueva(series de i)                     // RF-18
   quitarSerie(i, j): solo si no está hecha                                    // RF-19
   anadirEjercicio(ej): si < 20 → al final, con 3 × serieNueva([]) (10 reps, sin peso); pide su última vez  // RF-20
   quitarEjercicio(i): la pantalla ya ha confirmado si tenía series hechas     // RF-22

_guardar(nuevos):                       // encadenado: un guardado no empieza hasta que acaba el anterior (D-3)
   r = await repo.guardar(Entrenamiento(dia, nuevos))
   Ok → ejercicios = nuevos; guardado = true; falloGuardar = false
   Error → falloGuardar = true; para cambios de texto, ejercicios = nuevos (se ve lo escrito y se reintenta
           con el siguiente cambio); para marcar, la serie sigue sin hacer (RF-30)
```

## 5. Interfaz

- **HomeScreen**: `[Hoy, Rutina, Ejercicios, Ajustes]` con los iconos `today`, `event_note`, `fitness_center` y `settings`; índice inicial 0.
- **Pestaña Hoy** (`EntrenamientoScreen`), `BlocBuilder` según el `status`:
  - **Cabecera**:
    - flecha anterior (`IconButton`, con tooltip);
    - fecha que se puede tocar: `Hoy · {fecha}` o `{fecha}`, con `formatearFechaLarga`. Al tocarla abre `showDatePicker` (`firstDate` = 1 de enero de 2000, `lastDate` = hoy);
    - flecha siguiente, desactivada si `!puedeAvanzar`;
    - botón **Hoy** si el día no es hoy;
    - debajo, `{nombre del día} · Semana {n}` si hay algo previsto, con la semana solo en las rutinas mensuales;
    - un `Chip` **Entrenado** si `esDiaEntrenado` (RF-2–RF-6).
  - **Sin ejercicios**: `EstadoVacio` con el texto **Aún no tienes rutina** / **Día de descanso** / **No hay ejercicios en este entrenamiento** (guardado y vacío), según el caso, y **Añadir ejercicio** (RF-8, RF-23).
  - **Con ejercicios**: `ListView` de tarjetas y, al final, **Añadir ejercicio** (desactivado con 20).
    - **Tarjeta**: el nombre con `nombreEjercicio` y la línea "La última vez ({fecha corta}): …", con cada serie como `formatearPeso × reps`, o solo `× reps` si el peso es 0, unidas por ` · ` (RF-24).
    - **Fila de serie**: `{n}` · campo de peso con el símbolo de la unidad · campo de reps · `Checkbox` · quitar. Los errores salen como `errorText` del campo.
  - **RNF-2**: los `Checkbox` están en la propia lista, así que cada serie cuesta un toque y no hay que abrir otra pantalla.
- **Añadir ejercicio** → `await pushNamed<Ejercicio>(selectorEjercicio)` → `anadirEjercicio`.
- **Quitar ejercicio** con series hechas → `AlertDialog` "¿Quitar «{ejercicio}» y sus series hechas?" (RF-22).
- **Fallo de guardado** → `SnackBar` con `comunErrorGuardar` (RF-30). **Fallo de carga** → `EstadoError` con **Reintentar** (RF-29).

## 6. Textos nuevos en los ARB (es, pt, en)

Los de la tabla de la spec, con estas claves:
- `navHoy`, `hoyCabeceraHoy({fecha})`, `hoyVolverHoy`, `hoyEntrenado`.
- `hoySinRutina`, `hoyDescanso`, `hoySinEjercicios`.
- `hoyAnadirSerie`, `hoyColSerie`, `hoyColPeso`, `hoyColReps`, `hoyUltimaVez({fecha}, {series})`, `hoyQuitarEjercicio`, `hoyConfirmarQuitar({ejercicio})`, `hoyQuitar`.
- Se reutilizan: `diaRutinaAnadir`, `diaRutinaErrorReps`, `diaRutinaErrorPeso`, `comunErrorGuardar`, `comunErrorCargar`, `comunReintentar`, `comunCancelar` y `rutinaSemana({n})`.

**Nuevos, que no estaban en la spec (revísalos):** son textos de accesibilidad, para TalkBack o VoiceOver.

| Clave | es | pt | en |
| --- | --- | --- | --- |
| `hoyDiaAnterior` | Día anterior | Dia anterior | Previous day |
| `hoyDiaSiguiente` | Día siguiente | Próximo dia | Next day |
| `hoySerieHecha({n})` | Serie {n} hecha | Série {n} feita | Set {n} done |
| `hoyQuitarSerie({n})` | Quitar serie {n} | Remover série {n} | Remove set {n} |

## 7. Base de datos (drift)

`schemaVersion`: **3 → 4**. Tablas nuevas; las de las specs 001 y 002 no cambian:

- **`entrenamientos`** (`EntrenamientoRow`): `id` (autoincrement), `dia` (texto `yyyy-MM-dd`, `UNIQUE`).
- **`ejercicios_realizados`** (`EjercicioRealizadoRow`):
  - `id`, `orden` (entero);
  - `entrenamiento_id` (→ `entrenamientos.id`, `ON DELETE CASCADE`);
  - `ejercicio_id` (→ `ejercicios.id`, sin cascada: un ejercicio en uso se archiva, nunca se elimina).
- **`series`** (`SerieRow`):
  - `id`, `orden` (entero);
  - `ejercicio_realizado_id` (→ `ejercicios_realizados.id`, `ON DELETE CASCADE`);
  - `peso_kg` (real, `CHECK >= 0`), `reps` (entero, `CHECK 1–100`), `hecha` (booleano).

No se guarda `asistio` ni `diaRutinaId` del modelo orientativo de `docs/ESPECIFICACION.md` (D-1).

**Migración** (`onUpgrade`): `if (from < 4) { createTable(entrenamientos); createTable(ejerciciosRealizados); createTable(series); }`.

**Esquema y test de migración**: `drift_dev schema dump` → `drift_schemas/drift_schema_v4.json`; `schema generate` → `test/generated_migrations/`. Los tests migran a **v4**:
- v3 → v4 con un ejercicio propio, una rutina con un día y las preferencias en lb, en pt;
- v1 → v4.

En los dos casos se comprueba que los datos siguen ahí y que el esquema coincide.

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/entrenamiento_del_dia_test.dart` | `previstoPara`: sin rutina, antes del inicio, día de descanso, semanal y mensual (rutina del 2025-12-29, día 2026-01-22 → semana 4, jueves). `desdePrevisto`: 4 series de 8 con 45,36 kg; sin peso → `null`; 10 series. `serieNueva`: copia de la última sin hacer y valores por defecto. `esDiaEntrenado`: `null`, todo sin hacer, una hecha. `seriesDeUltimaVez`: solo las hechas, con el ejercicio dos veces en orden. `puedeAvanzar`: hoy, ayer, cambio de año | RF-2, RF-3, RF-6, RF-7, RF-18, RF-24 |
| `test/domain/validaciones_entrenamiento_test.dart` | Reps 0/1/100/101/"a"/"8,5"; peso vacío → 0; `0`; `100` en lb → 45,36; `22,5`; `1000`; `1000,01`; `-5`; `abc`; dos errores a la vez | RF-15–RF-17 |
| `test/data/services/database/migracion_test.dart` (amplía) | v3 → v4 y v1 → v4 conservan todo; el esquema coincide con el v4 | RNF-4 |
| `test/data/repositories/entrenamiento_repository_drift_test.dart` (BD en memoria) | Día sin guardar → `null`. Guardar y leer: orden de ejercicios y series, el peso `null` se guarda como 0, `hecha`. Guardar otra vez sustituye. Entrenamiento vacío → no es `null` (RF-23). Mismo ejercicio dos veces. Un ejercicio archivado se devuelve. `ultimasVeces`: la más reciente anterior al día, ignora los días sin series hechas y los posteriores, con varios ejercicios a la vez. Borrar y sustituir la rutina no toca nada (RF-28). Errores → `Result.error` | RF-9, RF-10, RF-16, RF-23–RF-28 |
| `test/data/repositories/ejercicio_repository_drift_test.dart` (amplía) | Un propio usado **solo** en un entrenamiento se archiva al borrarlo y el entrenamiento lo sigue mostrando | RF-27 |
| `test/ui/entrenamiento/view_model/entrenamiento_cubit_test.dart` (reloj fijo, fakes) | Hoy con lo previsto; sin rutina y día de descanso; con entrenamiento guardado aunque la rutina cambie. `irA` hacia atrás y nunca después de hoy. `marcar` guarda y el día pasa a entrenado. Cambiar el peso en lb guarda 45,36. Reps no válidas no guardan y bloquean marcar. Añadir o quitar serie (límite de 10; una hecha no se quita). Añadir ejercicio (3 × 10, límite de 20) y pide su última vez. Quitar ejercicio y quedarse vacío. Guardados encadenados en orden. Error de guardado al marcar (no queda hecha) y al cambiar texto (se conserva). Error de carga | RF-2–RF-30 |
| `test/ui/entrenamiento/widgets/entrenamiento_screen_test.dart` (fakes) | Cabecera "Hoy · …" con el nombre del día y "Semana 2"; siguiente desactivada hoy; anterior y **Hoy**. Estados vacíos (sin rutina / descanso / vacío) con **Añadir ejercicio**. Series precargadas "45,36" en kg y "100" en lb. Marcar 4 series con 4 toques (RNF-2) y ver **Entrenado**. Error "Entre 1 y 100" junto al campo. **Añadir serie** desactivado con 10. Quitar ejercicio con confirmación. Línea "La última vez (12 ene): …" en es y "Last time (Jan 12): …" en en, con `× 12` para peso 0. Añadir desde un selector de prueba. `SnackBar` del error de guardado | RF-2–RF-8, RF-11–RF-24, RF-29, RF-30, RNF-2 |
| `test/ui/home/widgets/home_screen_test.dart` (amplía) | Cuatro pestañas; empieza en **Hoy**; Rutina sigue accesible | RF-1 |
| `test/utils/formatters_test.dart` (amplía) | `formatearFechaCorta` en es/pt/en | RF-24 |

Fakes nuevos: `test/fakes/fake_entrenamiento_repository.dart`, que cuenta los guardados y puede fallar al leer o al guardar. `appDePrueba` y el `MultiBlocProvider` de los tests de Home añaden `EntrenamientoCubit`. Reloj fijo: `() => DateTime(2026, 1, 22, 10)`.

## 10. Decisiones (con la alternativa descartada)

| # | Decisión | Alternativa descartada |
| --- | --- | --- |
| D-1 | **No se guarda** `asistio` ni el día de la rutina: "entrenado" se calcula (≥ 1 serie hecha) y lo previsto, a partir de la rutina actual. Así no hay dos fuentes de verdad, y las specs 004 y 007 parten de las series | Guardar `asistio` y `diaRutinaId`: se desincronizan y obligarían a tocar los entrenamientos al sustituir la rutina, lo que contradice RF-28 |
| D-2 | Cada cambio **reescribe el día completo** en una transacción (como máximo 20 × 10 = 200 series) | Actualizar serie a serie con ids en el dominio: más código y más casos de error para un ahorro inapreciable en SQLite local |
| D-3 | **Sin espera**: se guarda en cada cambio válido, y los guardados van encadenados en orden | Esperar 0,5 s tras el último cambio: si la app se cierra en ese medio segundo, el cambio se pierde (va contra RNF-1) |
| D-4 | `Serie.pesoKg` es `double?` en el dominio: `null` es "sin escribir" (lo previsto sin peso se ve vacío) y se guarda como 0 (RF-16). Tras el primer guardado se ve `0` (caso límite de la spec) | Guardar `null` en la BD: la spec dice que se guarda como 0, y las specs 004 y 007 tratarían `null` y 0 igual |
| D-5 | **La última vez**: el día se busca en SQL (`MAX(dia)` con alguna serie hecha) y las series las elige el dominio | Cargar todo el historial y buscar en Dart: crece sin límite con los años de uso |
| D-6 | Un día guardado y vacío **conserva su fila** en `entrenamientos` | Borrar la fila: el día volvería a mostrar lo previsto, lo que contradice RF-23 |
| D-7 | Un único `EntrenamientoCubit` en `home`, con el día mostrado en el estado; cambiar de día es `irA` + `cargar` | Una ruta por día: cada flecha apilaría pantallas, y la pestaña debe estar en la barra |
| D-8 | Cada ejercicio y cada serie lleva en el estado una **clave local** estable (un contador, que no se guarda) para las `Key` de los widgets: al quitar una fila, los campos de texto no se mezclan | `Key` por índice: al quitar el ejercicio 2, el 3 heredaría los controladores del 2 |
| D-9 | Al **marcar**, la serie se da por hecha solo tras guardarse (RF-30). Al **escribir**, el texto se queda en el campo y el estado aunque falle, y se reintenta con el siguiente cambio | Marcarla de forma optimista: se vería como hecha sin estar guardada, lo que contradice RF-30 |
| D-10 | El calendario empieza el 1 de enero de 2000 | Sin límite: `showDatePicker` exige `firstDate` |
| D-11 | La cabecera usa el `formatearFechaLarga` de la 002 (`jueves 22 de enero`, sin coma en es), igual que la pestaña Rutina | Un formato nuevo solo para coincidir con la coma del ejemplo de la spec |

## 11. Verificación

**Cubierto por tests**: las reglas de dominio (lo previsto, validaciones, series nuevas, entrenado, la última vez), el repositorio y la migración con BD en memoria, todos los métodos del Cubit con errores, y la pantalla en es/en con kg/lb.

**Prueba manual del autor** (de aquí salen los ⏸):
1. **Migración v3 → v4 con tus datos reales**: instalar encima y comprobar que la rutina, los ejercicios propios, las unidades y el idioma siguen igual.
2. **Uso real en el móvil**: los teclados de peso y reps, la coma decimal en es/pt y que 4 toques registran un ejercicio de 4 series.
3. **Cerrar la app a mitad del entrenamiento** (forzar su cierre desde el sistema) y reabrirla: no se pierde nada (RNF-1). Un test no puede matar el proceso.
4. **Calendario** de Flutter en es/pt/en sin días futuros, la flecha siguiente desactivada y **Hoy**.
5. **La última vez** al día siguiente con datos de verdad, y cambio de unidad (kg ↔ lb) con series guardadas.

## 12. Cobertura de requisitos

| RF / RNF / RC | Dónde se cumple | Test |
| --- | --- | --- |
| RF-1 | `home_screen.dart` | `home_screen_test` |
| RF-2–RF-6 | `entrenamiento_del_dia.dart` (`previstoPara`, `puedeAvanzar`, `esDiaEntrenado`), Cubit (`irA`), cabecera | dominio, Cubit, pantalla |
| RF-7–RF-10 | `desdePrevisto`, `cargar()`, `guardar` del repositorio | dominio, repositorio, Cubit |
| RF-11–RF-19 | `validarSerie`, `serieNueva`, Cubit (`marcar`, `cambiarPeso`, `cambiarReps`, `anadirSerie`, `quitarSerie`), `fila_serie.dart` | dominio, Cubit, pantalla |
| RF-20–RF-23 | Cubit (`anadirEjercicio`, `quitarEjercicio`), selector existente, fila vacía guardada | Cubit, repositorio, pantalla |
| RF-24, RF-25 | `ultimasVeces` + `seriesDeUltimaVez`, `formatearFechaCorta` | repositorio, dominio, pantalla |
| RF-26 | `_guardar` encadenado sin botón | Cubit; ⏸ (cerrar la app) |
| RF-27 | `_usado` | `ejercicio_repository_drift_test` |
| RF-28 | Tablas sin relación con la rutina (D-1) | repositorio |
| RF-29, RF-30 | Cubit (`status` error, `falloGuardar`), `EstadoError`, `SnackBar` | Cubit, pantalla |
| RNF-1 | Guardado inmediato (D-3) | ⏸ |
| RNF-2 | `Checkbox` en la lista | pantalla (4 toques) |
| RNF-3 | Funciones de dominio con reloj fijo | dominio |
| RNF-4 | Migración v4 | `migracion_test`; ⏸ |
| RC-1 | D-9, `SnackBar` | Cubit |
| RC-2 | Estados vacíos (RF-8, RF-23) | pantalla |
| RC-3 | ARB es/pt/en, formatos con el idioma activo | pantalla en es y en |
| RC-4 | `validarSerie` + `formatearPeso*` con la unidad | dominio, pantalla en kg y lb |
| RC-5 | Confirmación al quitar un ejercicio con series hechas; una serie hecha no se quita | Cubit, pantalla |
| RC-6 | No aplica (sin IA) | — |
