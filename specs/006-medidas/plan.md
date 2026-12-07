# Plan — Spec 006: Medidas corporales
Estado: aprobada

Spec: `specs/006-medidas/spec.md` (aprobada el 2026-12-06).

## 1. Qué existe ya

De las specs 001–005 (implementadas) se reutiliza:
- **Unidades**: `aCm`, `desdeCm` y `redondear` (`domain/unidades.dart`), `formatearMedida` (`utils/formatters.dart`) y `UnidadMedida` en las preferencias (cm o in, spec 001).
- **Peso corporal (spec 005)**: es la base de esta spec. Se reutilizan y generalizan:
  - el periodo de la gráfica (`PeriodoPeso` y `registrosDelPeriodo`);
  - la gráfica de `fl_chart` (`GraficaPeso`);
  - el patrón de diálogo que valida, confirma la sustitución o el borrado y vuelve a abrirse si falla el guardado (`DialogoPeso`, D-3 de la 005);
  - la validación con los límites en la unidad mostrada (D-4 de la 005).
- **La pantalla `PesoScreen`**, con su ruta `/peso` y el botón de la barra de Hoy, que pasan a ser la pantalla **Cuerpo** (RF-1 a RF-4).
- **Fechas y formatos**: `formatearFechaCorta`, `formatearNumero`, `diasEntre`, `aTextoIso` y `desdeTextoIso`.
- **Interfaz común**: `EstadoVacio`, `EstadoError` y los textos comunes.

Supabase y la Edge Function: **sin cambios**. **Ninguna dependencia nueva.**

## 2. Cambios que necesitan la aprobación del autor

- **Tabla nueva `medidas`** y `schemaVersion` 6 (§7). Es "Pregunta antes" en `AGENTS.md` y se aprueba con este plan.
- **Refactor de código de la spec 005** (D-5, D-6), sin cambiar su comportamiento:
  - `PeriodoPeso` pasa a llamarse `PeriodoGrafica`;
  - la gráfica se extrae a un widget compartido;
  - `PesoScreen` pasa a ser la pestaña **Peso** dentro de **Cuerpo**.

  Sus tests se adaptan a los nuevos nombres y siguen en verde (criterio de finalización).

## 3. Archivos y responsabilidades

### Domain (`lib/domain/`, puro)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `models/zona_medida.dart` | `enum ZonaMedida { cuello, hombros, pecho, cintura, cadera, brazoIzquierdo, brazoDerecho, antebrazo, musloIzquierdo, musloDerecho, gemelo }`. El orden de declaración es el orden fijo de la spec | RF-5, RF-10 |
| `models/medida.dart` | `@freezed Medida { ZonaMedida zona, DateTime dia, double valorCm }` | RF-5–RF-17 |
| `periodo_grafica.dart` (nuevo, extraído de `peso_corporal.dart`) | `enum PeriodoGrafica { dias30, dias90, todo }` y `enPeriodo<T>(items, diaDe, periodo, hoy:)`. `registrosDelPeriodo` del peso pasa a usarla | RF-7 (y RF-5 de la 005) |
| `medidas_corporales.dart` | Funciones del §4: `limitesMedida`, `validarMedida`, `validarSesion`, `resumenPorZona`, `historialDeZona` y `zonasOcupadas` | RF-5, RF-9, RF-11–RF-15, RF-18 |

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `services/database/app_database.dart` (modifica) | Tabla `Medidas` con `UNIQUE(zona, dia)`. `schemaVersion` 6 con `if (from < 6)` | RNF-5 |
| `repositories/medida_repository.dart` + `medida_repository_drift.dart` | Todo devuelve `Result` (§4.5):<br>• `listar()`: todas, por fecha<br>• `guardarSesion(dia, valores)`: en una transacción, *upsert* por zona y día<br>• `guardar(medida, {sustituye})`<br>• `borrar(zona, dia)` | RF-13–RF-17, RF-21 |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/cuerpo/widgets/cuerpo_screen.dart` (nuevo; sustituye a `PesoScreen` como pantalla) | `Scaffold` con el título **Cuerpo** y un `TabBar` (**Peso** \| **Medidas**) con `TabBarView`, que se desliza. Según la pestaña cambian el botón flotante (**Añadir peso** o **Añadir medidas**) y el menú ⋮, que solo aparece en Peso | RF-1–RF-4 |
| `ui/peso/widgets/peso_pestana.dart` (sale de `peso_screen.dart`) | El cuerpo de la antigua `PesoScreen` (resumen, periodo, gráfica, lista, vacío y error) y las funciones `editarPeso` y `editarObjetivo`, que usa `CuerpoScreen` | RF-3 |
| `ui/core/ui/grafica_serie.dart` (sale de `grafica_peso.dart`) | Gráfica de línea genérica que recibe:<br>• puntos `(DateTime dia, double valor)` ya en la unidad mostrada<br>• `formatearValor`<br>• una línea de objetivo opcional<br>`GraficaPeso` pasa a ser un envoltorio fino o desaparece | RF-7 (y RF-4–RF-7 de la 005) |
| `ui/medidas/view_model/medidas_state.dart` + `medidas_cubit.dart` | Pestaña **Medidas**:<br>• estado: `status`, `hoy`, `medidas` y `unidad`<br>• getter `resumen`<br>• `cargar()` y `guardarSesion(dia, valores)` → `bool` | RF-5, RF-13, RF-14, RF-19–RF-21 |
| `ui/medidas/widgets/medidas_pestana.dart` | Lista de zonas (`ListTile`: nombre, «84,5 cm · 22 ene», cambios), vacío y error. Al tocar una zona, abre su detalle y recarga al volver | RF-5, RF-6, RF-19, RF-20 |
| `ui/medidas/widgets/dialogo_sesion_medidas.dart` | Formulario **a pantalla completa** (`Dialog.fullscreen`, D-7):<br>• `AppBar` con cerrar, título y **Guardar**<br>• fecha (calendario hasta hoy)<br>• 11 `TextField` en orden, con el sufijo de la unidad y `TextInputAction.next`<br>• errores por campo y «Escribe al menos una medida.»<br>• confirmación de sustituir con los nombres de las zonas<br>Devuelve `(dia, valores en cm, textos)` | RF-10–RF-14 |
| `ui/medidas/widgets/nombre_zona.dart` | `nombreZona(ZonaMedida, AppLocalizations)` | RF-5, RF-7, RF-14, RF-16 |
| `ui/zona_medida/view_model/zona_medida_state.dart` + `zona_medida_cubit.dart` | Detalle de una zona:<br>• estado: `status`, `hoy`, `zona`, `medidas` de la zona, `unidad` y `periodo` (90 días)<br>• getters `delPeriodo` e `historial`<br>• `cargar(zona)`, `cambiarPeriodo`, `guardar(medida, {sustituye})` → `bool` y `borrar(dia)` → `bool`<br>• `sinMedidas` cuando se borra la última (RF-17) | RF-7–RF-9, RF-15–RF-17, RF-20, RF-21 |
| `ui/zona_medida/widgets/zona_medida_screen.dart` | Título con el nombre de la zona, periodo, `GraficaSerie` (o el mensaje de RF-8) e historial con las diferencias. Al tocar una medida se abre el diálogo de edición. Con `sinMedidas`, `Navigator.pop()` | RF-7–RF-9, RF-15–RF-17 |
| `ui/zona_medida/widgets/dialogo_medida.dart` | Como `DialogoPeso`, pero de una medida: fecha, valor, **Borrar** y las confirmaciones de sustituir y borrar con el nombre de la zona | RF-15, RF-16 |
| `ui/entrenamiento/widgets/entrenamiento_screen.dart` (modifica) | El tooltip del botón pasa a **Cuerpo** y abre `RouteNames.cuerpo` | RF-1 |
| `utils/formatters.dart` (modifica) | `formatearMedidaEnUnidad`, `formatearCambioMedida` (con signo), `simboloMedida` y `formatearMedidaEditable(…, decimales: 1)` | RF-5, RF-9, RF-18 |

### Rutas y DI
- `RouteNames.pesoCorporal` pasa a ser **`RouteNames.cuerpo = '/cuerpo'`**. Su `MultiBlocProvider` crea `PesoCubit` y `MedidasCubit`, cada uno con su `..cargar()`.
- **`RouteNames.zonaMedida = '/medidas/zona'`**: argumento `ZonaMedida`. Crea un `BlocProvider` con `ZonaMedidaCubit..cargar(zona)`.
- En DI: `registerLazySingleton<MedidaRepository>`, `registerFactory<MedidasCubit>` y `registerFactory<ZonaMedidaCubit>`.

## 4. Algoritmos (pseudocódigo)

### 4.1 Validar (RF-11, RF-12)
```
limitesMedida(unidad) = (redondear(desdeCm(5), 1), redondear(desdeCm(300), 1))   // cm 5–300; in 2–118,1
validarMedida(texto, unidad): igual que validarPeso (D-4 y D-5 de la 005) → MedidaValida(cm) | MedidaNoValida(min, max)
validarSesion(textos: Map<Zona, String>, unidad):
   escritos = textos con trim no vacío
   si escritos vacío → SesionConErrores(ninguna: true)
   errores = {zona: noValida} de los escritos no válidos
   si errores → SesionConErrores(errores)
   → SesionValida({zona: cm})
```

### 4.2 Resumen por zona (RF-5)
```
resumenPorZona(medidas):                           // ordenadas por día ascendente
   para cada zona de ZonaMedida.values con medidas:
      m = medidas de la zona
      ultima = m.last
      anterior = m.length >= 2 ? m[len-2] : null
      primera = m.length >= 3 ? m.first : null      // no se repite si es la anterior
      ResumenZona(zona, ultima, cambioAnterior: ultima − anterior, cambioPrimera: ultima − primera, diaPrimera)
```

### 4.3 Historial y periodo de una zona (RF-7, RF-9)
```
historialDeZona(medidasZona) → [(medida, diferencia?)] de la más reciente a la más antigua   // como conDiferencias
delPeriodo = enPeriodo(medidasZona, (m) => m.dia, periodo, hoy)
```

### 4.4 Zonas ocupadas (RF-14, RF-15)
```
zonasOcupadas(medidas, dia, zonas, {excepto}) → zonas de `zonas` con medida en `dia`,
   sin contar la medida que se edita (excepto = su día original)
```

### 4.5 Repositorio
```
guardarSesion(dia, valores):  transacción → para cada (zona, cm): INSERT … ON CONFLICT(zona, dia) DO UPDATE valor_cm
guardar(medida, sustituye?):  transacción → si sustituye != medida.dia: DELETE (zona, sustituye); upsert
borrar(zona, dia):            DELETE
```

### 4.6 Cubits
```
MedidasCubit.cargar(): hoy, medidas = repo.listar(), unidad = preferencias.unidadMedida → listo | error (RF-20)
MedidasCubit.guardarSesion(dia, valores) → repo.guardarSesion; ok → cargar(), true; error → false (RF-21)
ZonaMedidaCubit.cargar(zona): como el anterior, filtrando la zona; sinMedidas = cargado y vacío
ZonaMedidaCubit.guardar / borrar → igual; tras borrar la última, sinMedidas = true → la pantalla hace pop (RF-17)
```
La pantalla abre el diálogo, que ya ha validado y confirmado, y llama al Cubit. Si este devuelve `false`, muestra el `SnackBar` y vuelve a abrir el diálogo con lo escrito, como en la 005.

## 5. Interfaz

- **Hoy**: el botón de báscula tiene ahora el tooltip **Cuerpo**.
- **CuerpoScreen** (`/cuerpo`):
  - `AppBar`: título **Cuerpo**, `TabBar` (**Peso** \| **Medidas**) en el `bottom` y el menú ⋮ solo con la pestaña Peso.
  - `TabBarView`: **Peso** muestra `PesoPestana`, idéntica a la 005; **Medidas** muestra `MedidasPestana`.
  - Botón flotante extendido: **Añadir peso** o **Añadir medidas**, según la pestaña. Un listener del `TabController` decide cuál se muestra.
- **MedidasPestana**: `ListView` con un `ListTile` por zona:
  - título: el nombre de la zona;
  - subtítulo: «−0,7 cm · −1,5 cm desde 5 ene», solo con los cambios que existan;
  - a la derecha: «84,5 cm · 22 ene».
- **Formulario de la sesión** (pantalla completa):
  - `AppBar` con la ✕, **Añadir medidas** y **Guardar**;
  - la fecha (botón con el calendario);
  - los 11 campos con su etiqueta (el nombre de la zona) y el sufijo `cm` o `in`; el último con `TextInputAction.done`;
  - «Escribe al menos una medida.» en un `Text` de color de error sobre los campos.
- **ZonaMedidaScreen**: `AppBar` con el nombre de la zona; `SegmentedButton` de periodo; gráfica o mensaje; historial en `ListTile`.

## 6. Textos nuevos en los ARB (es, pt, en)

Los de la tabla de la spec, con estas claves:
- `cuerpoTitulo`, `cuerpoPestanaPeso`, `cuerpoPestanaMedidas`.
- `zonaCuello`, `zonaHombros`, `zonaPecho`, `zonaCintura`, `zonaCadera`, `zonaBrazoIzquierdo`, `zonaBrazoDerecho`, `zonaAntebrazo`, `zonaMusloIzquierdo`, `zonaMusloDerecho`, `zonaGemelo`.
- `medidasUltima({medida}, {fecha})`, `medidasDesdePrimera({cambio}, {fecha})`.
- `medidasAnadir`, `medidasEditar`, `medidasErrorRango({min}, {max}, {unidad})`, `medidasNingunaEscrita`.
- `medidasSustituirPregunta({fecha}, {zonas})`, `medidasBorrarPregunta({zona}, {fecha})`.
- `medidasGraficaSinDatos`, `medidasVacio`.

Se reutilizan de la 005: `pesoPeriodo30`, `pesoPeriodo90`, `pesoPeriodoTodo`, `pesoCampoFecha`, `pesoSustituir` y `pesoBorrar`. `pesoTitulo` deja de usarse: se borra de los tres ARB.

## 7. Base de datos (drift): versión 6

```
Medidas (tabla 'medidas', filas MedidaRow)
   id        INTEGER PK autoincrement
   zona      TEXT NOT NULL            -- nombre de ZonaMedida (textEnum)
   dia       TEXT NOT NULL            -- yyyy-MM-dd local
   valor_cm  REAL NOT NULL CHECK (valor_cm > 0)
   UNIQUE (zona, dia)
```
- `schemaVersion` 6. En `onUpgrade`, `if (from < 6)` → `createTable(medidas)`. No toca nada anterior.
- `drift_schema_v6.json` y `test/generated_migrations/` se regeneran.
- El `CHECK` va en `customConstraints`, porque `check()` daba el aviso `recursive_getters` (`MEMORY.md`).

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/medidas_corporales_test.dart` | Con el ejemplo de la spec:<br>• resumen en orden (Pecho, Cintura, Brazo derecho), +1 sin «desde la primera», −0,7 y −1,5 desde el 5 de enero, brazo sin cambios<br>• historial con −0,7 y −0,8<br>• `validarMedida`: 5 y 300 válidos; 4,9, 300,1, 0, negativo, texto y 2 decimales no válidos; 33 in → 83,82; 1,9 in no válido; límites en in 2 y 118,1<br>• `validarSesion`: ninguna escrita, un error entre varios válidos, vacíos ignorados<br>• `zonasOcupadas` (Cintura sí, Cuello no; con `excepto`) | RF-5, RF-9, RF-11–RF-15, RF-18 |
| `test/domain/periodo_grafica_test.dart` | `enPeriodo` con el límite de 30 y 90 días y Todo (lo que antes probaba `registrosDelPeriodo`) | RF-7 |
| `test/data/repositories/medida_repository_drift_test.dart` | Listar en orden; sesión con varias zonas; sesión que sustituye una zona y añade otra; editar cambiando la fecha; mover a una fecha ocupada; borrar; `Result.error` | RF-13–RF-17, RF-21 |
| `migracion_test.dart` (amplía) | De v5 a v6 con un peso, un objetivo, un entrenamiento y una rutina: todo intacto y la tabla `medidas` vacía. Las migraciones de v1 a v4 pasan a validar v6 | RNF-5 |
| `test/ui/medidas/view_model/medidas_cubit_test.dart` | Carga con el resumen; unidad; guardar la sesión recarga; si falla, `false` sin cambios; error de carga | RF-5, RF-13, RF-19–RF-21 |
| `test/ui/zona_medida/view_model/zona_medida_cubit_test.dart` | Carga de la zona; periodo; editar y borrar; borrar la última → `sinMedidas`; fallos → `false` | RF-7–RF-9, RF-15–RF-17, RF-21 |
| `test/ui/cuerpo/widgets/cuerpo_screen_test.dart` | Título **Cuerpo** y pestañas **Peso** y **Medidas**; al cambiar de pestaña, el botón pasa de **Añadir peso** a **Añadir medidas** y el menú ⋮ desaparece; en inglés **Body** / **Measurements** | RF-1–RF-4 |
| `test/ui/medidas/widgets/medidas_pestana_test.dart` (dentro de `CuerpoScreen`) | Lista del ejemplo en es, en in («33,3 in») y en en; vacío; error con Reintentar (Peso sigue bien)<br>Sesión: «Escribe al menos una medida.», error por campo «Entre 5 y 300 cm», guardar 3 medidas, sustituir solo Cintura (cancelar conserva lo escrito; aceptar), fallo → `SnackBar` y vuelve con lo escrito<br>Tocar una zona abre su detalle (ruta de prueba) | RF-4–RF-6, RF-10–RF-14, RF-18–RF-21, RNF-3 |
| `test/ui/zona_medida/widgets/zona_medida_screen_test.dart` | Título, gráfica (`LineChart`) o mensaje, periodos, historial; editar con cambio de fecha y día ocupado; borrar con confirmación; borrar la última cierra la pantalla; el diálogo con teclado no se desborda; error con Reintentar | RF-7–RF-9, RF-15–RF-17, RF-20, RF-21 |
| `peso_screen_test.dart` → `peso_pestana_test.dart` (adapta) | Los mismos 31 tests de la 005, montados dentro de `CuerpoScreen` (con un fake de medidas) y con los nombres nuevos | RF-3 |
| `entrenamiento_screen_test.dart` y `formatters_test.dart` (amplían) | El botón **Cuerpo** abre `/cuerpo`; los formatos de medida | RF-1, RF-5, RF-18 |

Fakes: `FakeMedidaRepository` (en memoria, con `fallarListar`, `fallarGuardar` y `fallarBorrar`). Reloj fijo en el 22 de enero de 2026.

## 10. Decisiones (con la alternativa descartada)

| # | Decisión | Alternativa descartada |
| --- | --- | --- |
| D-1 | Una tabla `medidas`, una fila por zona y día, con `UNIQUE(zona, dia)`. La «sesión» es solo la forma de introducirlas | Una tabla de sesiones con 11 columnas: obliga a una fila por fecha y complica editar o borrar una sola medida (RF-15, RF-16) |
| D-2 | La zona es un `enum` guardado por su nombre (`textEnum`), como las unidades y el idioma | Una tabla de zonas: la lista es fija y no hay zonas propias (spec) |
| D-3 | **Cuerpo** es una ruta con dos Cubits independientes (`PesoCubit` sin cambios y `MedidasCubit`), uno por pestaña, y cada pestaña es una vista con su estado | Un `CuerpoCubit` que junte peso y medidas: obligaría a rehacer la 005 y mezclaría dos funcionalidades |
| D-4 | El detalle de una zona es una ruta con su propio Cubit. Al volver, la pestaña Medidas recarga ("las vistas se recargan tras cada acción") | Compartir `MedidasCubit` con el detalle: un Cubit para dos pantallas, en contra de la regla de un Cubit por pantalla |
| D-5 | Se extrae `GraficaSerie` (genérica, en `ui/core/ui/`) a partir de `GraficaPeso`, y el peso la usa. La spec 007 también podrá usarla | Copiar la gráfica para las medidas: duplicaría unas 100 líneas de configuración de `fl_chart` |
| D-6 | `PeriodoPeso` pasa a llamarse `PeriodoGrafica`, con un `enPeriodo<T>` genérico en su propio archivo | Usar `PeriodoPeso` para las medidas: el nombre confundiría |
| D-7 | El formulario de la sesión es un **diálogo a pantalla completa** con **Guardar** en el `AppBar`. Con 11 campos y el teclado abierto, un `AlertDialog` quedaría muy apretado | Un `AlertDialog` desplazable: los botones quedan al final, después de los 11 campos y del teclado |
| D-8 | La sesión solo se guarda si todos los campos escritos son válidos. Los errores se muestran por campo y se guarda todo a la vez, en una transacción | Guardar los válidos y avisar de los demás: el usuario no sabría qué quedó guardado |
| D-9 | Los límites se validan en la unidad mostrada, redondeados a 1 decimal (cm 5–300; in 2–118,1), igual que D-4 de la 005 | Validar en cm: el mensaje y la validación no coincidirían en el límite |
| D-10 | Al borrar la última medida de una zona, el Cubit del detalle emite `sinMedidas` y la pantalla se cierra con un `BlocListener`. La pestaña recarga al volver (RF-17) | Dejar el detalle vacío abierto: la spec pide cerrarlo |
| D-11 | Cuerpo se abre siempre en la pestaña Peso, sin recordar la última | Recordar la pestaña (en memoria o guardada): la spec dice «al abrirse muestra Peso» |

## 11. Verificación

**Cubierto por tests**:
- las reglas de dominio con los ejemplos de la spec;
- el repositorio y la migración v6;
- los dos Cubits;
- la pantalla Cuerpo con sus pestañas, la pestaña Medidas con la sesión y el detalle de una zona, en es, en y pulgadas;
- todos los tests de la 005, adaptados.

**Prueba manual del autor** (de aquí sale el ⏸):
1. **Migración v6** instalando encima: tus pesos, tu objetivo y lo de las specs 001–004 siguen ahí.
2. **Cuerpo**: las pestañas se pueden tocar y deslizar, y el botón flotante y el menú cambian.
3. **Sesión con el teclado**: pasar de un campo al siguiente con «siguiente», la coma decimal y guardar varias medidas.
4. **La gráfica de una zona** y tocar un punto.
5. **Editar y borrar**, incluida la última medida de una zona.
6. **cm e in**, **pt y en**.

## 12. Cobertura de requisitos

| RF / RNF / RC | Dónde se cumple | Test |
| --- | --- | --- |
| RF-1 | Tooltip y ruta `/cuerpo` | Hoy, Cuerpo |
| RF-2–RF-4 | `CuerpoScreen` | Cuerpo |
| RF-5, RF-6 | `resumenPorZona`, `MedidasPestana` | Dominio, Cubit, pestaña |
| RF-7–RF-9 | `ZonaMedidaScreen`, `GraficaSerie`, `historialDeZona`, `enPeriodo` | Dominio, Cubit, detalle; ⏸ (tocar un punto) |
| RF-10–RF-14 | `DialogoSesionMedidas`, `validarSesion`, `zonasOcupadas`, `guardarSesion` | Dominio, repositorio, Cubit, pestaña |
| RF-15–RF-17 | `DialogoMedida`, `ZonaMedidaCubit`, D-10 | Repositorio, Cubit, detalle |
| RF-18 | `validarMedida`, formatos | Dominio, pestaña en in |
| RF-19–RF-21 | Estados vacío y de error, reabrir tras un fallo | Cubits, pestaña, detalle |
| RNF-1 | Datos locales | — |
| RNF-2 | `medidas_corporales_test.dart` con reloj fijo | Dominio |
| RNF-3 | Botón Cuerpo + pestaña + **Añadir medidas** + **Guardar** | Pestaña |
| RNF-4 | Lectura única de las medidas y cálculo en memoria | ⏸ |
| RNF-5 | Migración v6 | Migración; ⏸ |
| RC-1 | RF-21 | Pestaña, detalle |
| RC-2 | RF-19 | Pestaña |
| RC-3 | ARB, `intl` | es y en; ⏸ en pt |
| RC-4 | RF-18 | Dominio, pestaña |
| RC-5 | RF-16 (borrar) y RF-14 (sustituir) | Pestaña, detalle |
| RC-6 | No aplica | — |
