# Plan — Spec 005: Peso corporal
Estado: aprobada

Spec: `specs/005-peso-corporal/spec.md` (aprobada el 2026-12-06).

## 1. Qué existe ya

De las specs 001–004 (implementadas) se reutiliza:
- **Unidades**: `aKg`, `desdeKg` y `redondear` (`domain/unidades.dart`), y `formatearPeso` y `formatearPesoEditable` (`utils/formatters.dart`). Los pesos se guardan en kg y se muestran en la unidad elegida (RF-19).
- **Preferencias**: el modelo `Preferencias` y su repositorio, con la unidad de peso. Aquí se amplían con el objetivo.
- **Fechas**: `soloFecha`, `sumarDias`, `diasEntre`, `aTextoIso`, `desdeTextoIso` y `formatearFechaCorta` (`22 ene` / `22 de jan.` / `Jan 22`).
- **La barra de Hoy** (`_BarraDia`), donde ya está el botón **Asistencia**. El de peso va a su lado (RF-1).
- **Patrón de diálogo que valida y devuelve el valor**: `dialogo_ejercicio_planificado.dart` (spec 002), que se toma como modelo de los formularios (D-3).
- **Interfaz común**: `EstadoVacio`, `EstadoError`, `comunGuardar`, `comunCancelar`, `comunErrorCargar`, `comunErrorGuardar`, `comunReintentar` y `Dimens`.
- **Migraciones**: el patrón `if (from < n)` con los esquemas en `drift_schemas/` y el test con `SchemaVerifier`.

Supabase y la Edge Function: **sin cambios**.

## 2. Dependencias (decisión del autor)

- **`fl_chart: ^1.3.2`**: la gráfica de línea (RF-4 a RF-7). Arrastra `equatable`. El autor la aprobó en la spec el 2026-12-06 (constitución, principio 1), y la spec 007 podrá reutilizarla.

**Cambio de tablas de drift** ("Pregunta antes" en `AGENTS.md`): una tabla nueva y una columna nueva en `preferencias` (§7). Se aprueba junto con este plan.

## 3. Archivos y responsabilidades

### Domain (`lib/domain/`, puro)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `models/registro_peso.dart` | `@freezed RegistroPeso { DateTime dia, double pesoKg }`. El día es su clave: uno por día | RF-9–RF-16 |
| `models/preferencias.dart` (modifica) | Nuevo campo `double? pesoObjetivoKg` | RF-3, RF-17, RF-18 |
| `peso_corporal.dart` | Funciones del §4:<br>• `validarPeso(texto, unidad)` → `ValidacionPeso` (`sealed`: `PesoValido(pesoKg)` / `PesoNoValido(min, max)`), con `limitesPeso(unidad)` y las constantes `pesoMinimoKg = 20` y `pesoMaximoKg = 300`<br>• `pesoActual`, `cambioEnDias`, `distanciaAlObjetivo`, `registrosDelPeriodo` (`enum PeriodoPeso { dias30, dias90, todo }`), `conDiferencias` y `hayRegistroEn` | RF-2, RF-3, RF-5, RF-9, RF-12, RF-14, RF-17, RF-19 |

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `services/database/app_database.dart` (modifica) | Tabla `RegistrosPeso` y columna `peso_objetivo_kg`. `schemaVersion` 5 con `if (from < 5)` (§7) | RNF-5 |
| `repositories/peso_repository.dart` + `peso_repository_drift.dart` | `listar()`: todos los registros, en orden de fecha. `guardar(registro, {DateTime? sustituye})`, en una transacción (§4.6). `borrar(dia)`. Todo devuelve `Result` | RF-9, RF-13–RF-16, RF-22 |
| `repositories/preferencias_repository*.dart` (modifica) | Lee `pesoObjetivoKg`. Nuevo `guardarPesoObjetivo(double? kg)` | RF-17, RF-18 |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/peso/view_model/peso_state.dart` + `peso_cubit.dart` | Estado y métodos del §4.7. Recibe `PesoRepository`, `PreferenciasRepository` y el reloj | RF-2–RF-22 |
| `ui/peso/widgets/peso_screen.dart` | `AppBar` con el título y el menú ⋮ (**Peso objetivo**). Botón flotante **Añadir peso**. Cuerpo: resumen, selector de periodo, gráfica y lista. Estados vacío y de error. Abre los diálogos y, si devuelven un valor, llama al Cubit | RF-2, RF-3, RF-5, RF-8–RF-10, RF-15–RF-17, RF-20–RF-22 |
| `ui/peso/widgets/grafica_peso.dart` | `LineChart` de `fl_chart` (D-6):<br>• eje horizontal: días desde el primer registro del periodo;<br>• eje vertical: el peso en la unidad elegida;<br>• objetivo como `HorizontalLine` discontinua con su etiqueta;<br>• al tocar un punto, su fecha corta y su peso | RF-4, RF-6, RF-7 |
| `ui/peso/widgets/dialogo_peso.dart` | Formulario de un registro: fecha (calendario hasta hoy), peso con autofocus y el sufijo de la unidad, y error junto al campo. Botones **Guardar** y **Cancelar**, y **Borrar** si edita. Devuelve `AccionPeso` (`sealed`: `GuardarPeso(registro)` / `BorrarPeso()`) | RF-10–RF-12, RF-15, RF-16 |
| `ui/peso/widgets/dialogo_objetivo.dart` | Formulario del objetivo con la misma validación. Botones **Guardar**, **Cancelar** y **Quitar objetivo**. Devuelve `double?` en un envoltorio, para distinguir "quitar" de "cancelar" | RF-17, RF-18 |
| `ui/entrenamiento/widgets/entrenamiento_screen.dart` (modifica) | Botón **Peso corporal** (`Icons.monitor_weight`) en `_BarraDia` → `pushNamed(RouteNames.pesoCorporal)` | RF-1 |
| `utils/formatters.dart` (modifica) | `formatearCambioPeso(kg, unidad, locale)`: con signo (`−0,8 kg`, `+1,2 lb`, `0 kg`) | RF-2, RF-9 |

### Rutas y DI
- `RouteNames.pesoCorporal = '/peso'`, sin argumentos. En `AppRouter`: `BlocProvider(create: (_) => getIt<PesoCubit>()..cargar(), child: PesoScreen())`.
- En `setupDependencies`: `registerLazySingleton<PesoRepository>(PesoRepositoryDrift)` y `registerFactory<PesoCubit>`.

## 4. Algoritmos (pseudocódigo)

### 4.1 Validar un peso (RF-12, RF-17)
```
limitesPeso(unidad) = (redondear(desdeKg(20, unidad), 1), redondear(desdeKg(300, unidad), 1))
                       // kg: 20–300; lb: 44,1–661,4 (D-4)
validarPeso(texto, unidad):
   t = trim(texto)
   si t no encaja con ^\d+([.,]\d)?$ → PesoNoValido(limites)        // vacío, texto, negativo, 2 decimales
   v = número(t)
   si v < min o v > max → PesoNoValido(limites)
   devolver PesoValido(redondear(aKg(v, unidad), 2))                 // 165 lb → 74,84
```

### 4.2 Peso actual y cambios (RF-2)
```
ordenados por día ascendente (el repositorio ya los da así)
pesoActual(r) = r.isEmpty ? null : r.last
cambioEnDias(r, dias):
   actual = pesoActual(r); si null → null
   limite = sumarDias(actual.dia, −dias)
   anterior = último de r con diasEntre(dia, limite) >= 0; si null → null
   devolver actual.pesoKg − anterior.pesoKg                         // en kg; se convierte al mostrar
```

### 4.3 Distancia al objetivo (RF-3)
```
distanciaAlObjetivo(actualKg, objetivoKg, unidad):
   d = redondear(|desdeKg(actualKg) − desdeKg(objetivoKg)|, 1)       // en la unidad mostrada
   devolver (distancia: d, alcanzado: d == 0)
```

### 4.4 Periodo y lista (RF-5, RF-9)
```
registrosDelPeriodo(r, periodo, hoy):
   todo   → r
   dias30 → los de dia >= hoy − 29;  dias90 → dia >= hoy − 89
conDiferencias(r) → [(registro, diferencia?)] de más reciente a más antiguo;
   diferencia = pesoKg − pesoKg del registro anterior en el tiempo; null en el primero
hayRegistroEn(r, dia, {excepto}) → algún registro en `dia` que no sea `excepto`   // RF-14
```

### 4.5 Gráfica (RF-4, RF-6, RF-7)
```
puntos = registrosDelPeriodo(...) → FlSpot(x: diasEntre(primero.dia, dia), y: desdeKg(pesoKg, unidad))
si puntos < 2 → mensaje (RF-8)
minY/maxY = min/max de los puntos y del objetivo (si hay), con un margen de 1 unidad
objetivo → ExtraLinesData(HorizontalLine(y, dashArray: [6, 4], label))
tooltip  → formatearFechaCorta(primero.dia + x) + formatearPeso(...)
eje X    → 3–4 etiquetas de fecha corta repartidas
```

### 4.6 Repositorio: guardar (RF-13–RF-15)
```
guardar(registro, sustituye?):                            // sustituye = día original al editar
   transacción:
      si sustituye != null y sustituye != registro.dia → DELETE dia = sustituye
      INSERT … ON CONFLICT(dia) DO UPDATE SET peso_kg     // uno por día (el que ya estaba se sustituye, RF-14)
```
La confirmación de RF-14 la pide la pantalla antes de llamar (`hayRegistroEn`). El repositorio solo garantiza que quede uno por día.

### 4.7 Cubit de peso
```
Estado: status (cargando | listo | error), hoy, registros (ascendente), unidad, objetivoKg?, periodo (90 días)
   getters: actual, cambio7, cambio30, distancia, delPeriodo, lista (conDiferencias)
cargar(): hoy = soloFecha(ahora()); registros = repo.listar(); prefs = preferencias.obtener()
   alguno falla → error (RF-21)
cambiarPeriodo(p): emitir con p                                 // sin volver a leer
guardar(registro, sustituye?) → Future<bool>: repo.guardar; ok → cargar() y true; error → false (RF-22)
borrar(dia) → Future<bool>; guardarObjetivo(kg?) → Future<bool>: igual
```
La pantalla abre el diálogo y, si devuelve un valor, comprueba RF-14 y llama al Cubit. Si este devuelve `false`, muestra el `SnackBar` del error de guardado y **vuelve a abrir el diálogo con lo escrito** (D-3), de modo que no se pierde nada.

## 5. Interfaz

- **Hoy**: la barra queda así: `[‹] fecha [Asistencia] [Peso corporal] (Hoy) [›]`. El botón nuevo lleva tooltip.
- **PesoScreen** (`/peso`):
  - `AppBar`: título **Peso corporal** y menú ⋮ con **Peso objetivo**.
  - Botón flotante extendido **Añadir peso**.
  - **cargando**: un indicador de progreso. **error**: `EstadoError`. **Sin registros**: `EstadoVacio` con el mensaje de RF-20 y, si hay objetivo, "Objetivo: 75 kg".
  - **Con registros**, en un `ListView`:
    1. **Resumen** (`Card`): «78,2 kg · 22 ene» en grande; debajo, «−0,8 kg en 7 días · −2,8 kg en 30 días» (solo los que existan) y «A 3,2 kg del objetivo (75 kg)» u «Objetivo alcanzado».
    2. **Periodo**: `SegmentedButton<PeriodoPeso>` con 30 días, 90 días y Todo.
    3. **Gráfica** de unos 220 de alto, o el mensaje de RF-8.
    4. **Lista**: un `ListTile` por registro, con la fecha corta como título, el peso a la derecha y la diferencia en gris («−0,4 kg»). Al tocarlo, se abre el diálogo de edición.
- **Diálogo de peso**:
  - título **Añadir peso** o **Editar peso**;
  - fila de fecha con un botón que abre `showDatePicker(lastDate: hoy)`;
  - `TextField` de peso: teclado decimal, autofocus, sufijo `kg`/`lb` y `errorText` al guardar si no es válido;
  - acciones: **Borrar** (solo al editar, con su confirmación), **Cancelar** y **Guardar**.
- **Diálogo de objetivo**: título **Peso objetivo**, el mismo campo y, si ya hay objetivo, **Quitar objetivo**.

## 6. Textos nuevos en los ARB (es, pt, en)

Los de la tabla de la spec, con estas claves:
- `pesoTitulo`, `pesoActual({peso}, {fecha})`, `pesoCambio7({cambio})`, `pesoCambio30({cambio})`.
- `pesoDistanciaObjetivo({distancia}, {objetivo})`, `pesoObjetivoAlcanzado`.
- `pesoPeriodo30`, `pesoPeriodo90`, `pesoPeriodoTodo`, `pesoGraficaSinDatos`.
- `pesoAnadir`, `pesoEditar`, `pesoCampoFecha`, `pesoCampoPeso`, `pesoErrorRango({min}, {max})`.
- `pesoSustituirPregunta({fecha})`, `pesoSustituir`, `pesoBorrarPregunta({fecha})`, `pesoBorrar`.
- `pesoObjetivo`, `pesoQuitarObjetivo`, `pesoVacio`.

**Nuevos, que no estaban en la spec (revísalos):**
| Clave | es | pt | en |
| --- | --- | --- | --- |
| `pesoEditar` | Editar peso | Editar peso | Edit weight |
| `pesoObjetivoActual({objetivo})` (estado vacío con objetivo) | Objetivo: {objetivo} | Meta: {objetivo} | Goal: {objetivo} |

`{min}` y `{max}` llegan ya formateados con su unidad («44,1 lb»), igual que `{peso}`, `{cambio}`, `{distancia}` y `{objetivo}`.

## 7. Base de datos (drift): versión 5

```
RegistrosPeso (tabla 'registros_peso', filas RegistroPesoRow)
   id       INTEGER PK autoincrement
   dia      TEXT NOT NULL UNIQUE          -- yyyy-MM-dd local
   peso_kg  REAL NOT NULL CHECK (peso_kg > 0)
preferencias: + peso_objetivo_kg REAL NULL
```
- `schemaVersion` 5. En `onUpgrade`, `if (from < 5)`: `createTable(registrosPeso)` y `addColumn(tablaPreferencias, pesoObjetivoKg)`. No toca nada anterior.
- `dart run drift_dev schema dump` → `drift_schemas/drift_schema_v5.json` y `schema generate` → `test/generated_migrations/`.
- La validación del rango vive en el dominio. La base de datos solo exige `> 0` (D-4).

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/peso_corporal_test.dart` | Con el ejemplo de la spec (hoy 22 ene, 6 registros, objetivo 75):<br>• actual 78,2; cambios −0,8 y −2,8; con un solo registro → `null`<br>• distancia 3,2; 75,04 → alcanzado; en lb, distancia en lb<br>• 30 días → 5 registros, 90 días y Todo → 6; diferencias de la lista<br>• `validarPeso`: 20, 300 y `78,2` válidos; `78.2` con punto; 19,9, 300,1, `0`, `-5`, vacío, `abc` y `78,25` no válidos; 165 lb → 74,84; 44 lb no válido y 44,1 sí; límites en lb 44,1 y 661,4<br>• `hayRegistroEn` (con `excepto`)<br>• cambio de año | RF-2, RF-3, RF-5, RF-9, RF-12, RF-14, RF-19 |
| `test/data/repositories/peso_repository_drift_test.dart` | Guardar y listar en orden; guardar en un día con registro lo sustituye; editar cambiando la fecha (borra la anterior); mover a un día ocupado deja uno; borrar; `Result.error` si la BD falla | RF-9, RF-13–RF-16, RF-22 |
| `test/data/repositories/preferencias_repository_drift_test.dart` (amplía) | Guardar, leer y quitar el objetivo | RF-17, RF-18 |
| `test/data/services/database/migracion_test.dart` (amplía) | v4 → v5 (con un entrenamiento, una rutina, un ejercicio propio y preferencias en lb): datos intactos, tabla nueva vacía y objetivo nulo. También v1 → v5 | RNF-5 |
| `test/ui/peso/view_model/peso_cubit_test.dart` (reloj fijo, fakes) | Carga con el resumen; `cambiarPeriodo`; guardar o borrar recarga; un error al guardar o borrar devuelve `false` sin cambiar el estado; objetivo; error de carga | RF-2–RF-5, RF-13–RF-18, RF-21, RF-22 |
| `test/ui/peso/widgets/peso_screen_test.dart` | En es:<br>• resumen «78,2 kg · 22 ene», «−0,8 kg en 7 días», «A 3,2 kg del objetivo (75 kg)»<br>• periodos; la gráfica presente (`LineChart`) o el mensaje con 1 registro<br>• lista con diferencias<br>• añadir: error de rango junto al campo, guardar, confirmar al sustituir (cancelar y aceptar)<br>• editar y borrar con confirmación; objetivo: fijar y quitar<br>• fallo al guardar: `SnackBar` y el diálogo vuelve a abrirse con lo escrito<br>• vacío; error con Reintentar<br>En lb: «172,4 lb». En en: «Body weight», «−0,8 kg in 7 days» | RF-2–RF-22 |
| `test/ui/entrenamiento/widgets/entrenamiento_screen_test.dart` (amplía) | El botón **Peso corporal** abre la ruta `/peso` | RF-1 |
| `test/utils/formatters_test.dart` (amplía) | `formatearCambioPeso` con signo, 0 y en lb | RF-2, RF-9 |

Fakes: `FakePesoRepository` (en memoria, con `fallarListar`, `fallarGuardar` y `fallarBorrar`) y `FakePreferenciasRepository` ampliado con el objetivo. Reloj fijo: `() => DateTime(2026, 1, 22, 8)`.

RF-7 (tocar un punto de la gráfica) no se prueba con un test de widget, porque `fl_chart` pinta con un `CustomPainter`. Se comprueba en el ⏸.

## 10. Decisiones (con la alternativa descartada)

| # | Decisión | Alternativa descartada |
| --- | --- | --- |
| D-1 | Tabla `registros_peso` con `dia` único. El repositorio hace un *upsert* por día, de modo que nunca hay dos registros el mismo día | Permitir varios por día y elegir uno al leer: la spec fija uno por día |
| D-2 | El objetivo es una columna de `preferencias` (`peso_objetivo_kg`, que admite `null`) | Una tabla propia: para un solo valor es demasiado, y el objetivo general de la spec 008 irá también en las preferencias |
| D-3 | Los formularios son **diálogos** que validan con el dominio y devuelven el valor, como el de los ejercicios planificados de la 002. Guarda el Cubit de la pantalla y, si falla, la pantalla vuelve a abrir el diálogo con lo escrito (RF-22) | Una ruta con su propio Cubit para cada formulario: dos pantallas y dos Cubits más para dos campos |
| D-4 | El rango se valida **en la unidad mostrada** con los límites redondeados a 1 decimal (kg 20–300; lb 44,1–661,4), para que el mensaje y la validación coincidan. Por eso en lb se puede guardar 300,01 kg, y la BD solo exige `> 0` | Validar en kg: 661,4 lb (300,006 kg) daría error aunque el mensaje dijera que es válido |
| D-5 | Se exige como máximo 1 decimal con su propia expresión, en lugar de `leerNumero`, que admite 2 | Aceptar 2 decimales: se guardaría algo distinto de lo que se ve (spec, casos límite) |
| D-6 | El eje horizontal de la gráfica son los días reales desde el primer punto, así que los huecos se ven como tiempo (casos límite) | Un índice por registro: dos semanas sin pesarse parecerían un día |
| D-7 | El Cubit carga todos los registros (unos 1100 en 3 años) y filtra el periodo en memoria. Cambiar de periodo no vuelve a leer (RNF-4) | Una consulta por periodo: más lecturas sin necesidad, y el resumen necesita registros fuera del periodo |
| D-8 | Los cambios a 7 y 30 días se calculan desde la fecha del peso actual, no desde hoy (spec, definiciones) | Desde hoy: con el último registro de hace 10 días, el «cambio a 7 días» no tendría sentido |
| D-9 | Salir del diálogo sin guardar no pide confirmación (spec, navegación). Solo se pierde lo que se estaba escribiendo | Confirmar el descarte: un paso más para un formulario de un campo |

## 11. Verificación

**Cubierto por tests**:
- las reglas del dominio (validación, conversión, cambios, objetivo, periodos y lista), con los ejemplos de la spec;
- el repositorio, la migración v5, el Cubit y la pantalla en es, en y lb;
- el botón en Hoy.

**Prueba manual del autor** (de aquí salen los ⏸):
1. **Migración v5** instalando encima: tus datos de las specs 001–004 siguen ahí.
2. **La barra de Hoy** con dos botones: la fecha sigue legible.
3. **La gráfica en el móvil**: el aspecto, los puntos, la línea del objetivo, tocar un punto (RF-7) y el cambio de periodo.
4. **Teclado decimal** con coma y el calendario hasta hoy en el diálogo.
5. **pt y en**, y **lb**.

## 12. Cobertura de requisitos

| RF / RNF / RC | Dónde se cumple | Test |
| --- | --- | --- |
| RF-1 | `_BarraDia`, `RouteNames.pesoCorporal` | Hoy |
| RF-2, RF-3 | `pesoActual`, `cambioEnDias`, `distanciaAlObjetivo`, resumen | Dominio, Cubit, pantalla |
| RF-4, RF-6, RF-7 | `grafica_peso.dart` | Pantalla (presencia); ⏸ |
| RF-5, RF-8 | `registrosDelPeriodo`, `SegmentedButton` | Dominio, Cubit, pantalla |
| RF-9 | `conDiferencias`, lista | Dominio, pantalla |
| RF-10–RF-12 | `dialogo_peso.dart`, `validarPeso` | Dominio, pantalla |
| RF-13–RF-15 | `PesoCubit.guardar`, repositorio (§4.6), `hayRegistroEn` | Repositorio, Cubit, pantalla |
| RF-16 | `PesoCubit.borrar`, confirmación | Repositorio, pantalla |
| RF-17, RF-18 | `dialogo_objetivo.dart`, `guardarPesoObjetivo` | Preferencias, Cubit, pantalla |
| RF-19 | `validarPeso`, formatos | Dominio, pantalla en lb |
| RF-20–RF-22 | Estados vacío y de error, D-3 | Cubit, pantalla |
| RNF-1 | Datos locales | — |
| RNF-2 | `peso_corporal_test.dart` con reloj fijo | Dominio |
| RNF-3 | Botón en Hoy + **Añadir peso** + escribir + **Guardar** | Pantalla |
| RNF-4 | D-7 | ⏸ |
| RNF-5 | Migración v5 | Migración; ⏸ |
| RC-1 | RF-22 | Pantalla |
| RC-2 | RF-20 | Pantalla |
| RC-3 | ARB, `intl` | Pantalla en es y en; ⏸ en pt |
| RC-4 | RF-19 | Dominio, pantalla |
| RC-5 | RF-16 (borrar) y RF-14 (sustituir) | Pantalla |
| RC-6 | No aplica | — |
