# Plan — Spec 004: Asistencia
Estado: aprobada

Spec: `specs/004-asistencia/spec.md` (aprobada el 2026-12-05).

## 1. Qué existe ya

De las specs 001–003 (implementadas) se reutiliza:
- **Lo previsto para una fecha**: `previstoPara(rutina, dia)` (spec 003) ya devuelve `null` sin rutina, antes de su fecha de inicio y en los días de descanso. Con él se sabe si un día es **previsto** (RF-4, RF-10).
- **Fechas**: `soloFecha`, `sumarDias`, `lunesDe`, `diasEntre`, `aTextoIso` y `desdeTextoIso`, que cruzan meses, años y el cambio de hora sin saltos (casos límite).
- **Datos**: `RutinaRepository.obtener()` y las tablas `entrenamientos`, `ejercicios_realizados` y `series` (spec 003). **No hace falta ninguna tabla nueva** (RNF-4).
- **Pestaña Hoy**: `EntrenamientoCubit.irA(fecha)` muestra cualquier día pasado (RF-2), y `_BarraDia` es donde va el botón **Asistencia** (RF-1).
- **Interfaz común**: `EstadoVacio`, `EstadoError` (con `comunErrorCargar` y `comunReintentar`, RF-14) y `Dimens`.
- **Formatos**: `intl` ya es dependencia y se usa para las fechas.

Supabase y la Edge Function: **sin cambios**.

## 2. Dependencias

**Ninguna nueva.** El calendario se dibuja con widgets de Flutter (D-8), sin paquetes de calendario.

## 3. Archivos y responsabilidades

### Domain (`lib/domain/`, puro, sin Flutter ni drift)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `asistencia.dart` | `enum EstadoDia { entrenado, extra, falta, pendiente, previsto, ninguno }`. `estadoDia(dia, {rutina, entrenados, hoy})`. `@freezed Adherencia { previstos, entrenados }` con `porcentaje` → `int?` (`null` si no hay previstos; redondeo de la mitad hacia arriba). `adherencia({desde, hasta, rutina, entrenados, hoy})`. `@freezed ResumenMes { adherencia, faltas, extras }` y `resumenMes(mes, …)`. `ultimas4Semanas(…)`: los 28 días que terminan hoy. `racha({rutina, entrenados, hoy})` → `int`. `semanasDelMes(mes)` → `List<List<DateTime?>>`: filas de lunes a domingo, con `null` fuera del mes. `primeroDeMes(fecha)`, `sumarMeses(mes, n)` y `puedeAvanzarMes(mes, hoy)` | RF-3, RF-4, RF-6–RF-12 |

`entrenados` es un `Set<DateTime>` de fechas locales sin hora. Todas las funciones reciben "hoy" como parámetro.

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `data/repositories/entrenamiento_repository.dart` (modifica) | Nuevo método `diasEntrenados({required DateTime hasta})` → `Set<DateTime>`: los días hasta `hasta` (incluido) con al menos una serie hecha | RF-4, RF-7–RF-12 |
| `data/repositories/entrenamiento_repository_drift.dart` (modifica) | Implementación con una consulta `SELECT DISTINCT e.dia … WHERE s.hecha = 1 AND e.dia <= ?` (D-2) | ídem |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/asistencia/view_model/asistencia_state.dart` + `asistencia_cubit.dart` | Estado y métodos en §4.4. Recibe `RutinaRepository`, `EntrenamientoRepository` y el reloj (`this._ahora = DateTime.now`) | RF-3–RF-14 |
| `ui/asistencia/widgets/asistencia_screen.dart` | Pantalla **Asistencia**: `AppBar` con el título; cabecera del mes con flechas; `CalendarioMes`; leyenda; resumen (mes, últimas 4 semanas, racha). Estados vacío y de error. Tocar un día → `Navigator.pop(dia)` | RF-2–RF-9, RF-12–RF-14 |
| `ui/asistencia/widgets/calendario_mes.dart` | Cuadrícula de 7 columnas: iniciales de los días y una celda por día con su número, el icono de su estado y un borde si es hoy. Etiqueta de accesibilidad "{día}: {estado}". Tocable solo si el día es hoy o anterior. Recibe `onDia` (callback) | RF-2–RF-4 |
| `ui/core/ui/estado_dia_visual.dart` | Icono y color del tema de cada `EstadoDia`, compartidos por el calendario y la leyenda, para que el color nunca sea la única pista | RF-4, RF-5 |
| `ui/entrenamiento/widgets/entrenamiento_screen.dart` (modifica) | Botón **Asistencia** (`Icons.calendar_month`) en `_BarraDia`: `pushNamed<DateTime>(asistencia, arguments: dia)` y, si vuelve con un día, `irA(dia)` | RF-1, RF-2 |
| `utils/formatters.dart` (modifica) | `formatearMes(mes, locale)`: `enero de 2026` / `janeiro de 2026` / `January 2026` (`DateFormat.yMMMM`). `inicialesDias(locale)`: lunes a domingo con `DateFormat('EEEEE')`, es decir `L M X J V S D` / `S T Q Q S S D` / `M T W T F S S` | RF-3 |

### Rutas y DI
- `RouteNames.asistencia = '/asistencia'`: recibe como argumento el día mostrado en Hoy (`DateTime`) y devuelve `DateTime?`, el día tocado. En `AppRouter`: `MaterialPageRoute<DateTime>` con `BlocProvider(create: (_) => getIt<AsistenciaCubit>()..cargar(mes: dia))`.
- `setupDependencies`: `registerFactory<AsistenciaCubit>`.

## 4. Algoritmos (pseudocódigo)

### 4.1 Estado de un día
```
estadoDia(dia, rutina, entrenados, hoy):
   previsto = previstoPara(rutina, dia) != null         // ya es null antes del inicio (RF-10)
   entrenado = entrenados.contains(dia)
   si diasEntre(hoy, dia) > 0:                           // futuro
      devolver previsto ? previsto : ninguno
   si entrenado: devolver previsto ? entrenado : extra
   si previsto: devolver dia == hoy ? pendiente : falta
   devolver ninguno
```

### 4.2 Adherencia
```
adherencia(desde, hasta, …):
   previstos = entrenadosPrevistos = 0
   para dia de desde a min(hasta, hoy):
      según estadoDia(dia): entrenado → previstos++, entrenadosPrevistos++
                            falta     → previstos++
                            pendiente / extra / ninguno → nada
   devolver Adherencia(previstos, entrenadosPrevistos)
porcentaje = previstos == 0 ? null : (entrenados * 100 / previstos).round()   // 87,5 → 88 (D-7)

resumenMes(mes): adherencia(primer día, último día) + nº de faltas y de extras del mes (hasta hoy)
ultimas4Semanas(hoy) = adherencia(desde: hoy − 27 días, hasta: hoy)
```

### 4.3 Racha
```
racha(rutina, entrenados, hoy):
   si rutina == null → 0
   lunes = lunesDe(hoy)
   estados = [estadoDia(lunes + i) para i en 0..6]
   si alguna falta en estados → 0                        // la semana en curso rompe si tiene faltas
   n = cumplida(estados) ? 1 : 0                         // cumplida: ≥1 día previsto y ninguno falta, pendiente ni previsto (futuro)
   semana = lunes − 7
   mientras diasEntre(rutina.fechaInicio, semana) >= 0:  // no antes del inicio
      estados = días de esa semana
      si ningún día previsto en estados → semana −= 7; continuar   // ni suma ni rompe
      si alguna falta → salir
      n++; semana −= 7
   devolver n
```
Con el ejemplo de la spec: la semana del 12 al 18 tiene una falta, así que da 0. Si no la tuviera, da 2, y 3 al entrenar el viernes 23.

### 4.4 Cubit de la asistencia
```
Estado: status (cargando | listo | error), hoy, mes (día 1), rutina?, entrenados,
        semanas (List<List<(DateTime, EstadoDia)?>>), resumenMes, adherencia4Semanas, racha,
        sinDatos (sin rutina y sin ningún día entrenado), puedeAvanzarMes
cargar(mes): hoy = soloFecha(ahora()); rutina = rutinas.obtener(); entrenados = repo.diasEntrenados(hasta: hoy)
   cualquiera falla → error (RF-14)
   _calcular(primeroDeMes(mes))
mesAnterior() / mesSiguiente(): _calcular(sumarMeses(mes, ∓1)); el siguiente solo si puedeAvanzarMes   // sin volver a leer (D-1)
_calcular(mes): llama a semanasDelMes, estadoDia, resumenMes, ultimas4Semanas y racha → emite
```
RF-11: la asistencia se recalcula cada vez que se abre, porque `cargar()` lee la rutina actual. No hay streams.

### 4.5 Repositorio
```
diasEntrenados(hasta):
   SELECT DISTINCT e.dia FROM entrenamientos e
     JOIN ejercicios_realizados r ON r.entrenamiento_id = e.id
     JOIN series s ON s.ejercicio_realizado_id = r.id
   WHERE s.hecha = 1 AND e.dia <= aTextoIso(hasta)
   → { desdeTextoIso(dia) }
```

## 5. Interfaz

- **Hoy**: en `_BarraDia`, `actions` queda así: `[Asistencia, (Hoy), siguiente]`. El botón **Asistencia** tiene tooltip con el nombre.
- **AsistenciaScreen** (`/asistencia`, pantalla completa por encima de la barra), `BlocBuilder` según el `status`:
  - **cargando**: un indicador de progreso. **error**: `EstadoError` (RF-14). **sinDatos**: `EstadoVacio` con el mensaje de RF-13.
  - **listo**, en un `ListView`:
    1. Fila del mes: `IconButton` de mes anterior, `formatearMes` y `IconButton` de mes siguiente, desactivado si `!puedeAvanzarMes` (RF-3, RF-6).
    2. `CalendarioMes` (RF-3, RF-4).
    3. Leyenda: un `Wrap` con el icono y el nombre de los 5 estados (RF-5).
    4. Resumen (`Card`):
       - "Este mes: 88 % · 7 de 8 días", o "Este mes: sin días previstos", y debajo "1 falta · 1 extra" (RF-7, RF-9);
       - "Últimas 4 semanas: 75 %", o "Últimas 4 semanas: sin días previstos" (RF-8, RF-9);
       - "Racha: 3 semanas", o "Sin racha", con un icono de llama (RF-12).
- **Celda del día**:
  - número del día y, debajo, el icono del estado:
    - entrenado: `check_circle` (primary);
    - extra: `add_circle` (tertiary);
    - falta: `cancel` (error);
    - pendiente: `schedule` (outline);
    - previsto: `radio_button_unchecked` (outline);
  - borde (primary) si es hoy;
  - los días futuros no responden al toque;
  - `Semantics(label: "22 de enero: Pendiente")`.
- **Tocar un día** (hoy o anterior) → `Navigator.pop(dia)` → Hoy hace `irA(dia)` (RF-2). Volver sin tocar → `pop(null)`: Hoy no cambia de día.

## 6. Textos nuevos en los ARB (es, pt, en)

Los de la tabla de la spec, con estas claves:
- `asistenciaTitulo`.
- `asistenciaEntrenado`, `asistenciaExtra`, `asistenciaFalta`, `asistenciaPendiente`, `asistenciaPrevisto`.
- `asistenciaMesAdherencia({porcentaje}, {entrenados}, {previstos})`, `asistenciaFaltasExtras({faltas}, {extras})` (plurales ICU), `asistencia4Semanas({porcentaje})`, `asistenciaRacha({n})` (plural), `asistenciaSinRacha`.
- `asistenciaMesAnterior`, `asistenciaMesSiguiente`, `asistenciaVacio`.

**Adaptados de la spec (revísalos):** en la spec, "Sin días previstos" sustituye al porcentaje. Como hay dos periodos, cada uno lleva su prefijo:

| Clave | es | pt | en |
| --- | --- | --- | --- |
| `asistenciaMesSinPrevistos` | Este mes: sin días previstos | Este mês: sem dias previstos | This month: no planned days |
| `asistencia4SemanasSinPrevistos` | Últimas 4 semanas: sin días previstos | Últimas 4 semanas: sem dias previstos | Last 4 weeks: no planned days |

**Nuevo, que no estaba en la spec (revísalo):** `asistenciaDiaEstado({dia}, {estado})`, la etiqueta de accesibilidad de cada celda: "{dia}: {estado}" en los tres idiomas.

El error de carga reutiliza `comunErrorCargar` y `comunReintentar`.

## 7. Base de datos (drift)

**Sin cambios.** `schemaVersion` sigue en 4: la asistencia se calcula a partir de la rutina y los entrenamientos (RNF-4).

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/asistencia_test.dart` | Con el ejemplo de la spec (rutina L-X-V desde el 2026-01-05, hoy jueves 22): estados del mes (entrenado, falta el 14, extra el 17, previsto el 23 y siguientes, ninguno en los descansos, extra el 3 antes del inicio). Adherencia 7 de 8 → 88. Pendiente si hoy fuera el miércoles 21 → 6 de 7 → 86. Sin rutina → todo extra y sin adherencia. Rutina sin empezar. Rutina mensual con una semana 4 con menos días. Un día guardado sin series hechas cuenta como falta. Últimas 4 semanas cruzando de diciembre a enero. Racha 0, 2 y 3 (el viernes 23 entrenado con hoy viernes); semana sin previstos en medio; no cuenta antes del inicio. `semanasDelMes` (enero de 2026 empieza en jueves: 5 filas; febrero de 2027, en lunes). `sumarMeses` cruzando de año. `puedeAvanzarMes` | RF-3, RF-4, RF-6–RF-12 |
| `test/data/repositories/entrenamiento_repository_drift_test.dart` (amplía) | `diasEntrenados`: incluye los días con alguna serie hecha hasta `hasta`; excluye los guardados sin series hechas, los vacíos y los posteriores; sin datos → vacío; error → `Result.error` | RF-4 |
| `test/ui/asistencia/view_model/asistencia_cubit_test.dart` (reloj fijo, fakes) | Carga en el mes pedido con el resumen, las 4 semanas y la racha del ejemplo. `mesAnterior` y `mesSiguiente` (con tope en el mes de hoy) sin volver a leer. `sinDatos`. Error de la rutina o de los días. Recargar tras cambiar la rutina del fake recalcula las faltas (RF-11) | RF-3, RF-6–RF-14 |
| `test/ui/asistencia/widgets/asistencia_screen_test.dart` | En es: "enero de 2026", iniciales `L M X J V S D`, iconos por estado y borde en hoy, leyenda, "Este mes: 88 % · 7 de 8 días", "1 falta · 1 extra", "Racha"/"Sin racha". Mes anterior: "diciembre de 2025" y "sin días previstos". Mes siguiente desactivado. Tocar el día 14 devuelve esa fecha y un día futuro no hace nada. Vacío y error con Reintentar. En en: "January 2026", `M T W T F S S`, "This month: 88% · 7 of 8 days" | RF-2–RF-9, RF-12–RF-14 |
| `test/ui/entrenamiento/widgets/entrenamiento_screen_test.dart` (amplía) | El botón **Asistencia** abre la ruta con el día mostrado; si vuelve con una fecha, Hoy la muestra; si vuelve sin fecha, no cambia | RF-1, RF-2 |
| `test/utils/formatters_test.dart` (amplía) | `formatearMes` e `inicialesDias` en es, pt y en | RF-3 |

Fakes: `FakeEntrenamientoRepository.diasEntrenados` se calcula a partir de sus `guardados` con `esDiaEntrenado`. Reloj fijo: `() => DateTime(2026, 1, 22, 10)`.

## 10. Decisiones (con la alternativa descartada)

| # | Decisión | Alternativa descartada |
| --- | --- | --- |
| D-1 | Al abrir la pantalla se leen **una vez** la rutina y todos los días entrenados hasta hoy (unos 400 en 2 años). Cambiar de mes recalcula en memoria | Una consulta por mes: más llamadas, y la racha y las 4 semanas necesitan datos de otros meses de todos modos |
| D-2 | La consulta de los días entrenados filtra `hecha = 1` en SQL y devuelve solo fechas: se justifica por rendimiento (RNF-3). La regla sigue siendo la misma que `esDiaEntrenado` del dominio, y un test del repositorio lo comprueba | Cargar los entrenamientos completos y aplicar `esDiaEntrenado` en Dart: con 2 años supone miles de series leídas para saber unas 400 fechas |
| D-3 | `EstadoDia` incluye `ninguno` en vez de usar `null`: el `switch` de la celda es exhaustivo | `EstadoDia?`: obliga a tratar el `null` aparte en cada `switch` |
| D-4 | **Racha**: si la semana en curso tiene una falta, la racha es 0. Una semana cumplida exige que no queden días previstos pendientes ni futuros | Contar solo semanas terminadas: la racha no reflejaría una falta de esta semana hasta el lunes siguiente |
| D-5 | La pantalla **devuelve** el día tocado (`pop(dia)`) y la pestaña Hoy llama a su propio `irA` | Que el Cubit de la asistencia llame al de Hoy: Cubits acoplados, lo que prohíben las reglas de estado |
| D-6 | Pantalla aparte, abierta desde Hoy (decisión del autor), con su propia ruta y su Cubit | Una pestaña nueva: la barra se llenaría antes de las specs de peso, medidas y progreso |
| D-7 | Porcentaje con `round()` de Dart, que redondea la mitad hacia arriba en positivos (87,5 → 88) | Truncar (87,5 → 87): se vería peor de lo que es |
| D-8 | Calendario dibujado con `Column`/`Row` (7 columnas) y celdas propias | Un paquete de calendario (`table_calendar`): dependencia nueva (constitución, principio 1) para algo sencillo |
| D-9 | Las iniciales de los días salen de `intl` (`EEEEE`), ordenadas de lunes a domingo | Escribirlas en los ARB: `intl` ya las trae en los tres idiomas |
| D-10 | RF-11 se cumple porque la pantalla recarga al abrirse: no hay caché ni streams | Escuchar los cambios de la rutina: lo prohíben las reglas (sin streams) |

## 11. Verificación

**Cubierto por tests**: los estados de un día, la adherencia, las últimas 4 semanas, la racha y la cuadrícula del mes, con los ejemplos de la spec y "hoy" fijo; la consulta de los días entrenados; el Cubit (meses, vacío, errores y recálculo); la pantalla en es y en; y la navegación desde y hacia Hoy.

**Prueba manual del autor** (de aquí sale el ⏸):
1. Con tus **datos reales**, las marcas del mes coinciden con lo que entrenaste y con tu rutina, y la adherencia y la racha cuadran.
2. **La barra de Hoy** con el nuevo botón: que la fecha de la cabecera no quede demasiado cortada en el móvil.
3. **Aspecto del calendario** en el móvil: tamaño de las celdas, iconos y colores, el borde de hoy y la leyenda. Esto no se puede verificar con tests.
4. **Editar la rutina** (quitar un día) y volver a la asistencia: las faltas cambian (RF-11).
5. **pt y en**: nombre del mes, iniciales de los días y textos del resumen.
6. **Rendimiento**: el mes aparece al momento (RNF-3).

## 12. Cobertura de requisitos

| RF / RNF / RC | Dónde se cumple | Test |
| --- | --- | --- |
| RF-1 | Botón en `_BarraDia`, ruta `asistencia` | `entrenamiento_screen_test` |
| RF-2 | `CalendarioMes.onDia` → `pop(dia)` → `irA` | Pantalla de asistencia y de Hoy |
| RF-3 | `semanasDelMes`, `formatearMes`, `inicialesDias` | Dominio, formatos, pantalla |
| RF-4, RF-5 | `estadoDia`, `estado_dia_visual.dart`, leyenda | Dominio, pantalla |
| RF-6 | `mesAnterior`, `mesSiguiente`, `puedeAvanzarMes` | Dominio, Cubit, pantalla |
| RF-7–RF-9 | `adherencia`, `resumenMes`, `ultimas4Semanas` | Dominio, Cubit, pantalla |
| RF-10 | `previstoPara` (null antes del inicio) | Dominio (extra antes del inicio) |
| RF-11 | `cargar()` al abrir (D-10) | Cubit; ⏸ |
| RF-12 | `racha` | Dominio, pantalla |
| RF-13, RF-14 | `sinDatos`, `EstadoVacio`, `EstadoError` | Cubit, pantalla |
| RNF-1 | Datos locales | — |
| RNF-2 | `asistencia_test.dart` con reloj fijo | Dominio |
| RNF-3 | D-1, D-2 | ⏸ |
| RNF-4 | Sin cambios en las tablas | — |
| RC-2 | RF-13 | Pantalla |
| RC-3 | ARB, `intl` | Pantalla en es y en; ⏸ en pt |
| RC-1, RC-4, RC-5, RC-6 | No aplican: no hay guardados, pesos ni borrados, y no usa IA | — |
