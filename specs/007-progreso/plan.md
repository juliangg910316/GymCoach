# Plan — Spec 007: Progreso por ejercicio
Estado: aprobada

Spec: `spec.md` (aprobada el 2026-12-08). Respeta `docs/constitution.md` y `AGENTS.md`.

## 1. Qué existe ya

- **Datos:** los entrenamientos, sus ejercicios realizados y sus series (spec 003), en las tablas `entrenamientos`, `ejercicios_realizados` y `series`. Para esta spec basta con lo que ya hay: **no hay tablas nuevas ni cambia `schemaVersion`** (RNF-5).
- **`EntrenamientoRepository`:**
  - `ultimasVeces` ya busca días con series hechas de un ejercicio en SQL (D-5 de la 003);
  - `_leer(dia)` monta un `Entrenamiento`, también con ejercicios archivados.
- **Dominio:**
  - `Serie{pesoKg?, reps, hecha}` y `EjercicioRealizado`;
  - `seriesDeUltimaVez`, que reúne las series hechas del mismo ejercicio repetido en un día;
  - `PeriodoGrafica` y `enPeriodo<T>` (spec 006);
  - `desdeKg` y `redondear` en `unidades.dart`.
- **UI:**
  - `GraficaSerie(puntos, formatear)`, `SelectorPeriodo`, `EstadoVacio` y `EstadoError` en `ui/core/ui/`;
  - `ZonaMedidaScreen` como modelo de pantalla de detalle;
  - en `TarjetaEjercicio`: el nombre (sin acción al tocarlo), el menú ⋮ con **Quitar ejercicio** y `_lineaUltimaVez`, que da formato a las series (`60 kg × 8 · × 12`);
  - en `FilaSerie`: el hueco de la derecha (48 dp) solo se usa para quitar una serie **no** hecha;
  - formatos: `formatearPeso` (1 decimal como máximo, sin miles) y `formatearFechaCorta`;
  - ARB `hoySerieConPeso`, `hoySerieSoloReps` y `hoyUltimaVez`, y los textos de los periodos.

## 2. Archivos

| Capa | Archivo | Acción | Responsabilidad | RF |
| --- | --- | --- | --- | --- |
| domain | `domain/models/sesion_ejercicio.dart` | crear | `@freezed SesionEjercicio{dia, series}`: las series hechas de un ejercicio en un día, en el orden del día | RF-10, RF-11 |
| domain | `domain/progreso.dart` | crear | 1RM, volumen, peso corporal, récords, puntos de la gráfica, historial, sustituir el día mostrado y series con récord (§3) | RF-6–RF-11, RF-14–RF-16 |
| data | `data/repositories/entrenamiento_repository.dart` | modificar | nuevo `sesiones({required List<int> ejercicioIds})` → `Future<Result<Map<int, List<SesionEjercicio>>>>` | RF-10, RF-14 |
| data | `data/repositories/entrenamiento_repository_drift.dart` | modificar | una sola consulta con `JOIN` e `IN`, solo las series hechas, ordenadas (§4.1) | RF-10, RNF-4 |
| ui | `ui/progreso/view_model/progreso_state.dart` | crear | `ProgresoStatus`, ejercicio, hoy, sesiones, unidad y periodo; getters `records`, `puntos`, `historial` y `delPeriodo` | RF-4–RF-12, RF-17, RF-18 |
| ui | `ui/progreso/view_model/progreso_cubit.dart` | crear | `cargar(ejercicio)` y `cambiarPeriodo` | RF-5–RF-12, RF-18 |
| ui | `ui/progreso/widgets/progreso_screen.dart` | crear | título, `_Records`, `_Grafica` (selector + `GraficaSerie` o mensaje), `_Historial`, vacío y error | RF-4–RF-13, RF-17, RF-18 |
| ui | `ui/core/ui/textos_dominio.dart` | modificar | `lineaSeries(l10n, series, unidad, idioma)` sale de `_lineaUltimaVez` para reutilizarla en el historial (D-6) | RF-11 |
| ui | `ui/entrenamiento/view_model/entrenamiento_state.dart` | modificar | `historialRecords` (`Map<int, List<SesionEjercicio>>`) y el getter `seriesConRecord` | RF-14–RF-16, RF-19 |
| ui | `ui/entrenamiento/view_model/entrenamiento_cubit.dart` | modificar | carga `sesiones` de los ejercicios del día (y del que se añade); si falla, sin distintivos | RF-14, RF-19 |
| ui | `ui/entrenamiento/widgets/tarjeta_ejercicio.dart` | modificar | nombre tocable, **Ver progreso** en el menú, `onVerProgreso`, y pasa `record` a cada fila | RF-1, RF-2 |
| ui | `ui/entrenamiento/widgets/fila_serie.dart` | modificar | `record: bool`: icono 🏆 en el hueco de la derecha de la serie hecha (D-5) | RF-14 |
| ui | `ui/entrenamiento/widgets/entrenamiento_screen.dart` | modificar | `pushNamed(RouteNames.progreso, arguments: ejercicio)`, sin recargar al volver | RF-2, RF-3 |
| routing | `routing/route_names.dart` y `app_router.dart` | modificar | `RouteNames.progreso = '/progreso'` (argumento `Ejercicio`) con `ProgresoCubit..cargar(ejercicio)` | RF-2 |
| config | `config/dependencies.dart` | modificar | `registerFactory<ProgresoCubit>` | — |
| l10n | `app_es.arb`, `app_pt.arb` y `app_en.arb` | modificar | claves de §6 | RC-3 |

## 3. Dominio (`lib/domain/progreso.dart`)

Todas las funciones son puras y trabajan en **kg**. Ninguna necesita «hoy», salvo el periodo, que ya lo recibe `enPeriodo`.

```text
peso(s)        = s.pesoKg ?? 0
unoRm(s)       = peso(s) × (1 + s.reps / 30)                      // Epley
volumen(ses)   = Σ peso(s) × s.reps  de ses.series
reps(ses)      = Σ s.reps            de ses.series
esDePesoCorporal(sesiones) = sesiones no vacías y todas sus series con peso(s) == 0
```

**Récords:**

```text
@freezed RecordSerie  { DateTime dia; int indice; Serie serie; double valor }
   // indice = posición de la serie entre las hechas de ese ejercicio en ese día
@freezed RecordSesion { DateTime dia; double valor }

@freezed sealed Records
  = RecordsConPeso      { RecordSerie pesoMaximo, RecordSerie mejor1Rm, RecordSesion mayorVolumen }
  | RecordsPesoCorporal { RecordSerie maxReps,    RecordSesion masRepsSesion }

Records? calcularRecords(List<SesionEjercicio> sesiones)   // sesiones en orden de fecha
  si sesiones vacía → null
  para cada sesión (de la más antigua a la más reciente) y cada serie en orden:
     candidato reemplaza al actual solo si lo SUPERA estrictamente   // empates: el más antiguo
       pesoMaximo: (peso, reps) mayor en orden lexicográfico
       mejor1Rm:   unoRm mayor
       maxReps:    reps mayor
  para cada sesión: mayorVolumen / masRepsSesion con la misma regla
  esDePesoCorporal ? RecordsPesoCorporal : RecordsConPeso
```

**Gráfica e historial:**

```text
List<({DateTime dia, double valor})> puntosDeProgreso(sesiones)    // RF-8, en kg o en reps
  corporal = esDePesoCorporal(sesiones)
  por sesión: (dia, corporal ? max(reps) : max(peso))

List<SesionEjercicio> historialDeProgreso(sesiones) = sesiones al revés   // RF-11
```

**Récord en Hoy** (RF-14 a RF-16):

```text
List<SesionEjercicio> conDiaMostrado(historial, ejercicioId, Entrenamiento delDia)
  // quita la sesión de delDia.dia y pone la del estado actual (series hechas del
  // ejercicio en ese día, con seriesDeUltimaVez), en su sitio por fecha; sin
  // series hechas, ese día no tiene sesión
  // → los cambios sin recargar se ven al momento (D-3)

Set<({int ejercicio, int serie})> seriesConRecord(Map<int, List<SesionEjercicio>> historial,
                                                   Entrenamiento delDia)
  para cada id de ejercicio en delDia:
     sesiones = conDiaMostrado(historial[id] ?? [], id, delDia)
     r = calcularRecords(sesiones)
     marcados = r es RecordsConPeso      ? {r.pesoMaximo, r.mejor1Rm}
              : r es RecordsPesoCorporal ? {r.maxReps} : {}
     quedarse con los de dia == delDia.dia y pasar su `indice` (k-ésima serie
       hecha del ejercicio en el día) a la posición (i, j) de delDia.ejercicios
       recorriendo los ejercicios con ese id y sus series hechas en orden
```

Las posiciones `(i, j)` cuentan las series sin hacer, así que coinciden con las filas de Hoy.

## 4. Datos

### 4.1 `EntrenamientoRepositoryDrift.sesiones`

```sql
SELECT e.dia, r.ejercicio_id, r.orden AS orden_r, s.orden AS orden_s, s.peso_kg, s.reps
FROM entrenamientos e
JOIN ejercicios_realizados r ON r.entrenamiento_id = e.id
JOIN series s ON s.ejercicio_realizado_id = r.id
WHERE s.hecha = 1 AND r.ejercicio_id IN (?, ?, …)
ORDER BY e.dia, r.orden, s.orden
```

- Las filas se agrupan en `SesionEjercicio`, por ejercicio y día, conservando el orden. Las series hechas del mismo ejercicio repetido en un día van a la misma sesión, como `seriesDeUltimaVez`.
- Los ids que no tienen sesiones no aparecen en el mapa, y con una lista de ids vacía devuelve un mapa vacío sin consultar.
- Una sola consulta, sin cargar entrenamientos enteros (RNF-4: unas 15.000 series en total; los ejercicios de un día traen unos pocos miles de filas).

## 5. Interfaz

### 5.1 Pantalla de progreso (RF-4 a RF-13, RF-17, RF-18)

- **Ruta:** `RouteNames.progreso = '/progreso'`, con argumento `Ejercicio` (el de la tarjeta, también si está archivado). Sin argumento válido, `_desconocida`, como las demás.
- **`ProgresoState`** (`@freezed`):
  - campos: `status {cargando, listo, error}`, `Ejercicio? ejercicio`, `DateTime? hoy`, `List<SesionEjercicio> sesiones` (de la más antigua a la más reciente), `UnidadPeso unidad` y `PeriodoGrafica periodo = dias90`;
  - getters:
    - `records` → `calcularRecords(sesiones)`;
    - `delPeriodo` → `enPeriodo(sesiones, …)`;
    - `puntos` → `puntosDeProgreso(delPeriodo)`, convertidos con `desdeKg` si no son de peso corporal;
    - `esDePesoCorporal`;
    - `historial`.
- **`ProgresoCubit`:**
  - recibe `EntrenamientoRepository`, `PreferenciasRepository` y el reloj;
  - `cargar(Ejercicio)` pide las `sesiones` de `[ejercicio.id]` y las preferencias; si falla, `error`;
  - `cambiarPeriodo`.
- **`ProgresoScreen`:**
  - `AppBar` con `nombreEjercicio(l10n, ejercicio)`, para que los predefinidos salgan en el idioma activo;
  - `cargando` → indicador; `error` → `EstadoError` con **Reintentar** (`cargar(state.ejercicio)`); sin sesiones → `EstadoVacio(progresoVacio)`;
  - si hay sesiones, un `ListView` con:
    1. `_Records`: tarjetas con el título del récord y el valor; las piezas se unen con `' · '`, como la última vez:
       - «65 kg × 3 · 22 ene»;
       - «80 kg · 60 kg × 10 · 22 ene»;
       - «1362,5 kg · 8 ene»;
       - «10 reps · 15 ene».
    2. `_Grafica`: `SelectorPeriodo` y, con 2 puntos o más en el periodo, `GraficaSerie(puntos, formatear: peso en la unidad o "{n} reps")`; con menos, el mensaje `progresoGraficaSinDatos`.
    3. `_Historial`: título **Historial** y un `ListTile` por sesión, con la fecha (`formatearFechaCorta`) como título y `lineaSeries(...)` como subtítulo. No se pueden tocar (RF-13).
  - Los pesos, el 1RM y el volumen pasan por `formatearPeso`, en kg o lb, y el eje usa `formatearPesoEnUnidad` (RF-17).

### 5.2 Hoy (RF-1 a RF-3, RF-14 a RF-16, RF-19)

- **`TarjetaEjercicio`:**
  - el nombre va en un `InkWell` con una altura mínima de 48 dp que llama a `onVerProgreso`;
  - en el menú, **Ver progreso** va antes de **Quitar ejercicio**;
  - nuevo parámetro `bool Function(int serie) esRecord`.
- **`FilaSerie`:** nuevo `record`. Si la serie está hecha, el hueco de la derecha (vacío hasta ahora, porque una serie hecha no se quita) muestra `Icon(Icons.emoji_events)` en el color `tertiary` del tema, con `Tooltip` y `Semantics(label: Récord)` (D-5). Lo que avisa es el icono, no el color.
- **`EntrenamientoState`:**
  - nuevo campo `historialRecords: Map<int, List<SesionEjercicio>>` (vacío por defecto);
  - getter `seriesConRecord` → `progreso.seriesConRecord(historialRecords, Entrenamiento(dia, ejercicios))`.

  Como el getter usa los `ejercicios` del estado, marcar, desmarcar, cambiar valores o quitar una serie actualiza los distintivos sin consultar la base de datos (RF-15, D-3).
- **`EntrenamientoCubit`:**
  - en `cargar()`, después de las últimas veces, `_historialRecords(ids)` → `sesiones(ejercicioIds)`;
  - si falla, mapa vacío: Hoy se ve y funciona, pero sin distintivos (RF-19);
  - `anadirEjercicio` pide también las sesiones del ejercicio nuevo si faltan, como ya hace con `ultimasVeces`.
- **`EntrenamientoScreen`:** `onVerProgreso: () => Navigator.pushNamed(context, RouteNames.progreso, arguments: realizado.ejercicio)`. Al volver **no** recarga: el progreso no cambia datos, así que el día y el estado siguen igual (RF-3).

## 6. Textos nuevos (ARB es · pt · en)

| Clave | es | pt | en |
| --- | --- | --- | --- |
| `hoyVerProgreso` | Ver progreso | Ver progresso | View progress |
| `progresoRecords` | Récords | Recordes | Records |
| `progresoPesoMaximo` | Peso máximo | Peso máximo | Heaviest weight |
| `progresoMejor1Rm` | Mejor 1RM estimado | Melhor 1RM estimado | Best estimated 1RM |
| `progresoMayorVolumen` | Mayor volumen | Maior volume | Highest volume |
| `progresoMaxReps` | Máximo de repeticiones | Máximo de repetições | Most reps |
| `progresoRepsSesion` | Más repeticiones en una sesión | Mais repetições em uma sessão | Most reps in a session |
| `progresoReps` (`{n}`, int) | {n} reps | {n} reps | {n} reps |
| `progresoHistorial` | Historial | Histórico | History |
| `progresoRecord` | Récord | Recorde | Record |
| `progresoGraficaSinDatos` | Entrena este ejercicio al menos 2 días en este periodo para ver la gráfica. | Treine este exercício pelo menos 2 dias neste período para ver o gráfico. | Train this exercise on at least 2 days in this period to see the chart. |
| `progresoVacio` | Aún no hay series hechas de este ejercicio. Márcalas como hechas en Hoy para ver tu progreso. | Ainda não há séries feitas deste exercício. Marque-as como feitas em Hoje para ver seu progresso. | No completed sets for this exercise yet. Mark them as done in Today to see your progress. |

Se reutilizan los textos de los periodos, `hoySerieConPeso`, `hoySerieSoloReps`, `comunReintentar` y `comunErrorCargar`.

## 7. Base de datos y Supabase

- **Drift:** sin cambios. Ni tablas ni `schemaVersion` (sigue en 6), y no hace falta migración (RNF-5).
- **Supabase y Edge Function:** sin cambios. Los récords se enviarán a la IA en la spec 008.

## 8. Decisiones

- **D-1. Todo se calcula y nada se guarda.** Los récords salen de las series hechas.
  - Descartado: una tabla de récords. Duplica datos, hay que mantenerla al editar días pasados y obliga a migrar.
- **D-2. Una consulta `sesiones(ids)` que devuelve solo las series hechas, agrupadas en `SesionEjercicio`.** Sirve igual para la pantalla de progreso (un id) y para Hoy (los ids del día).
  - Descartado: leer los entrenamientos con `_leer` día a día, que son N consultas con 15.000 series.
  - Descartado: calcular los récords en SQL, porque el 1RM, los empates y la regla de peso corporal son reglas de negocio que deben estar en `domain/` con sus tests.
- **D-3. El distintivo de Hoy se calcula en un getter del estado**, juntando el historial cargado y los `ejercicios` actuales en pantalla (`conDiaMostrado`). Así se actualiza al momento al marcar, desmarcar o editar (RF-15), sin esperar al guardado ni volver a consultar.
  - Descartado: recargar las sesiones tras cada cambio. Haría una consulta por toque, y el distintivo iría por detrás de la cola de guardados.
- **D-4. Una pantalla de progreso con su Cubit, en la ruta `/progreso` con el `Ejercicio` como argumento.** Pasar el modelo evita otra consulta para el título y sirve con ejercicios archivados (RF-2).
  - Descartado: pasar solo el id y volver a leer el ejercicio, que es una consulta más y obliga a manejar el caso de que no exista.
- **D-5. El distintivo es un icono 🏆 (`Icons.emoji_events`) en el hueco libre de la derecha de la serie hecha**, con la palabra **Récord** como tooltip y etiqueta de accesibilidad. No se mueve nada de la fila al aparecer o desaparecer. **Para revisar:** la spec dice «distintivo 🏆 **Récord**», y con esta opción la palabra solo se ve al mantener pulsado (y la lee el lector de pantalla).
  - Descartado: un `Chip` con el texto bajo la serie. Cambia la altura de la fila al marcarla y se lleva espacio en el gimnasio.
- **D-6. `lineaSeries` pasa a `textos_dominio.dart`**, para que la línea de la última vez y el historial del progreso den el mismo formato (RF-11). El texto de la última vez no cambia.
- **D-7. La gráfica de los ejercicios de peso corporal muestra repeticiones enteras con «{n} reps»** como formato del eje y de los puntos. Reutiliza `GraficaSerie` sin cambiarla.

## 9. Tests (se escriben primero)

- **`test/domain/progreso_test.dart`**, con los ejemplos de la spec:
  - `unoRm` (76; 70,9 redondeado; 80; 11,7);
  - `volumen` (1362,5; 855; 795), y la serie sin hacer no cuenta;
  - `esDePesoCorporal`: Dominadas sí; con lastre (10 kg × 5), no;
  - `calcularRecords`:
    - Press de banca: peso máximo 65 × 3 del 22 ene, 1RM 60 × 10 del 22 ene y volumen del 8 ene;
    - Dominadas: 10 reps del 15 ene y 18 del 22 ene;
    - sin el 22 ene, el empate de 1RM (76) lo tiene la primera serie del 8 ene;
    - 65 × 5 supera a 65 × 3;
    - sin sesiones, `null`;
  - `puntosDeProgreso`: 60, 62,5 y 65; Dominadas 8, 10 y 9;
  - `historialDeProgreso`, de la más reciente a la más antigua;
  - `conDiaMostrado`: sustituye el día, lo añade si es nuevo y lo quita si se queda sin series hechas;
  - `seriesConRecord`:
    - el 22 ene, {(0,0), (0,1)};
    - el 15 ene, ninguna;
    - al desmarcar 65 × 3 del 22 ene, el 15 ene pasa a tener (0,0);
    - con el mismo ejercicio dos veces en un día, las posiciones salen bien;
    - en un día con una serie sin hacer intercalada, el índice salta la serie sin hacer.
- **`test/data/repositories/entrenamiento_repository_drift_test.dart`** (BD en memoria), sobre `sesiones`:
  - agrupa por día y ordena;
  - ignora las series sin hacer;
  - une el mismo ejercicio repetido en un día;
  - devuelve varios ids a la vez y omite los que no tienen sesiones;
  - incluye un ejercicio archivado;
  - con una lista vacía devuelve un mapa vacío;
  - si falla la BD (`DROP TABLE series`), devuelve `Result.error`.
- **`FakeEntrenamientoRepository`:** implementa `sesiones` a partir de lo que tiene guardado, con un interruptor para fallar.
- **`test/ui/progreso/view_model/progreso_cubit_test.dart`**, con el reloj fijo en el 22 ene de 2026:
  - carga en `listo`, con records, puntos e historial y la unidad lb;
  - `cambiarPeriodo`;
  - un error da `error`, y `cargar` de nuevo lo recupera.
- **`test/ui/progreso/widgets/progreso_screen_test.dart`:**
  - título en es y en en;
  - los tres récords del ejemplo en kg;
  - en lb, «143,3 lb × 3», «176,4 lb · 132,3 lb × 10» y «3003,8 lb»;
  - Dominadas con «10 reps · 15 ene» y «18 reps · 22 ene»;
  - con 3 sesiones, un `LineChart`; con una, el mensaje de RF-9;
  - historial en orden;
  - estado vacío;
  - error y **Reintentar**;
  - textos en pt.
- **`test/ui/entrenamiento/...`** (Cubit y pantalla de Hoy):
  - tocar el nombre o **Ver progreso** abre `/progreso` con el ejercicio (ruta de prueba), y al volver sigue el mismo día;
  - las series con récord del ejemplo muestran el icono, con la etiqueta de accesibilidad «Récord»;
  - al desmarcar, el distintivo desaparece; al subir las repeticiones de otra serie por encima del récord, la marca pasa a esa serie;
  - si `sesiones` falla, Hoy se ve sin distintivos y se puede seguir marcando (RF-19);
  - todos los tests de la 003 siguen pasando.
- **Rendimiento (RNF-4):** un test de dominio con unas 15.000 series sintéticas comprueba que `calcularRecords` y `seriesConRecord` tardan bastante menos de 1 s. La pantalla completa en el móvil se revisa en el ⏸.

## 10. Verificación

- **Cubierto por los tests:** todas las reglas (RNF-2), la consulta, el Cubit, los estados de la pantalla, los textos, las unidades y el distintivo con sus cambios.
- **Lo prueba el autor a mano (⏸ al final, con sus datos reales):**
  1. Abrir el progreso tocando el nombre y desde ⏸ **Ver progreso**. Volver y comprobar que Hoy sigue en el mismo día.
  2. Comprobar que los récords coinciden con lo que recuerda, que la gráfica se ve (cambiar el periodo y tocar un punto) y que el historial es correcto.
  3. Marcar una serie que bata un récord: aparece 🏆. Desmarcarla: desaparece. Revisar que el icono sin texto visible se entiende (D-5).
  4. Un ejercicio de peso corporal, en repeticiones.
  5. lb, y un vistazo en pt y en.
  6. Que la pantalla y los distintivos se vean al momento con su historial real (RNF-4).

  Es lo que los tests no ven: el aspecto de la gráfica y del distintivo en el móvil, el tamaño de la zona táctil del nombre y la velocidad con datos reales.

## 11. Cobertura de RF

| RF | Dónde |
| --- | --- |
| RF-1, RF-2 | `TarjetaEjercicio`, `EntrenamientoScreen`, ruta `/progreso` |
| RF-3 | `EntrenamientoScreen`: no recarga al volver |
| RF-4, RF-5 | `ProgresoScreen` |
| RF-6, RF-7 | `calcularRecords` + `_Records` |
| RF-8, RF-9 | `puntosDeProgreso`, `enPeriodo` + `_Grafica` |
| RF-10 | `sesiones(ids)` sin filtro de fecha |
| RF-11 | `historialDeProgreso` + `lineaSeries` |
| RF-12 | `EstadoVacio` |
| RF-13 | historial sin acciones |
| RF-14–RF-16 | `seriesConRecord` + `conDiaMostrado` + `FilaSerie.record` |
| RF-17 | `formatearPeso` / `desdeKg` |
| RF-18 | `ProgresoStatus.error` + `EstadoError` |
| RF-19 | `EntrenamientoCubit`: mapa vacío si falla |
| RC-1, RC-5 | no aplican: la pantalla es de solo consulta |
| RC-2 | RF-12 |
| RC-3 | ARB es/pt/en |
| RC-4 | RF-17 |
| RC-6 | no aplica |
