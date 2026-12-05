# Plan — Spec 001: Ejercicios y ajustes
Estado: borrador

Spec: `specs/001-ejercicios-y-ajustes/spec.md` (aprobada el 2026-12-04).

## 1. Qué existe ya

- Solo la plantilla de `flutter create`: `lib/main.dart` (contador de ejemplo) y `test/widget_test.dart`. Ninguna dependencia del stack, ni DI, ni router, ni base de datos, ni l10n.
- `analysis_options.yaml` ya tiene los lints del proyecto y excluye el código generado.
- Nada de la spec está implementado. Este plan crea además el **esqueleto de arquitectura** que usarán todas las specs: `Result<T>`, DI, router, base de datos drift, l10n, tema provisional y la navegación principal.
- Supabase y la Edge Function: **sin cambios** en esta spec (llegan con la 008). No se crea `config/env.dart` ni se añade `supabase_flutter` todavía.

## 2. Dependencias (decisión del autor)

Todas forman parte del stack de la constitución o son sus herramientas imprescindibles. Aun así, `AGENTS.md` pide preguntar antes de añadirlas:

| Paquete | Tipo | Para qué | ¿En la constitución? |
| --- | --- | --- | --- |
| `flutter_localizations` (SDK) | dependencia | Textos propios de Flutter en es/pt/en (RC-3) | Sí |
| `intl` | dependencia | ARB, `NumberFormat` (RF-33) | Sí |
| `flutter_bloc` | dependencia | Cubits | Sí |
| `get_it` | dependencia | DI | Sí |
| `freezed_annotation` | dependencia | Modelos y estados | Sí (freezed) |
| `drift` | dependencia | Base de datos | Sí |
| `drift_flutter` | dependencia | Abrir la BD SQLite en Android/iOS (incluye `sqlite3_flutter_libs` y `path_provider`) | Herramienta de drift |
| `characters` | dependencia | Contar caracteres visibles en el nombre (caso límite de emojis). Ya llega como dependencia transitiva de Flutter; se declara para usarlo en `domain/` | **No** (ver D-3) |
| `build_runner`, `freezed`, `drift_dev` | dev | Generar código | Herramientas de freezed y drift |

Versiones: las últimas compatibles que resuelva `flutter pub add` al implementar (no se fijan en el plan). Se quita `cupertino_icons` (no se usa) — también a confirmar.

## 3. Archivos y responsabilidades

### Transversal
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `pubspec.yaml` | Dependencias de §2, `flutter: generate: true` | — |
| `l10n.yaml` | `arb-dir: lib/l10n`, plantilla `app_es.arb`, `nullable-getter: false` | RC-3 |
| `lib/main.dart` | `WidgetsFlutterBinding.ensureInitialized()` → `setupDependencies()` → `runApp(GymCoachApp())`. `GymCoachApp`: `MaterialApp` con tema, `localizationsDelegates`, `supportedLocales [es, pt, en]`, `localeResolutionCallback` (idioma del móvil si es es/pt/en; si no, `en`), `onGenerateRoute` del router | RF-1, RC-3 |
| `lib/config/dependencies.dart` | `getIt`, `setupDependencies()`: `AppDatabase` y repositorios como `registerLazySingleton`; Cubits como `registerFactory` | — |
| `lib/routing/route_names.dart` | `abstract final class RouteNames { home = '/', ejercicioForm = '/ejercicio' }` | RF-13, RF-14 |
| `lib/routing/app_router.dart` | `onGenerateRoute`: `home` → `MultiBlocProvider(EjerciciosCubit, AjustesCubit)` + `HomeScreen`; `ejercicioForm` (argumento `int?` id) → `BlocProvider(EjercicioFormCubit)` + `EjercicioFormScreen` | RF-1, RF-13, RF-14 |
| `lib/utils/result.dart` | `sealed class Result<T>` con `Ok<T>(value)` y `Error<T>(Exception error)` | RC-1 |
| `lib/utils/formatters.dart` | `formatearPeso(kg, unidad, locale)` y `formatearMedida(cm, unidad, locale)`: convierten con `domain/unidades.dart`, redondean a 1 decimal y formatean con `NumberFormat` (0–1 decimales, sin separador de miles) + símbolo (`kg`, `lb`, `cm`, `in`) | RF-33, RC-4 |
| `lib/l10n/app_es.arb`, `app_pt.arb`, `app_en.arb` | Textos de §6 | RC-3, RNF-5 |
| `lib/ui/core/themes/app_theme.dart` | `AppTheme.light`: Material 3, `ColorScheme.fromSeed` provisional (spec 009) | — |
| `lib/ui/core/themes/dimens.dart` | Márgenes y zona táctil mínima (48) | — |
| `lib/ui/core/ui/estado_vacio.dart` | Widget de mensaje sin datos (icono + texto) | RF-11, RC-2 |
| `lib/ui/core/ui/estado_error.dart` | Widget de error de carga con botón Reintentar | RC-1 |
| `lib/ui/core/ui/textos_dominio.dart` | `nombreGrupo(AppLocalizations, GrupoMuscular)`, `nombrePredefinido(AppLocalizations, EjercicioPredefinido)` (switch exhaustivo) y `nombresPredefinidos(AppLocalizations) → Map<EjercicioPredefinido, String>` | RF-4, RNF-5 |

### Domain (`lib/domain/`, solo `dart:`, `freezed_annotation` y `characters`)
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `models/grupo_muscular.dart` | `enum GrupoMuscular { pecho, espalda, hombros, biceps, triceps, piernas, gluteos, abdomen }` (el orden del enum es el de la spec) | RF-5 |
| `models/ejercicio_predefinido.dart` | `enum EjercicioPredefinido` con los 35 valores del anexo, cada uno con su `GrupoMuscular`; `name` es la clave estable que se guarda en la BD (`pressBanca`, `pressInclinadoMancuernas`…) | RF-3 |
| `models/ejercicio.dart` | `@freezed sealed class Ejercicio`: `Ejercicio.predefinido(id, EjercicioPredefinido tipo)` y `Ejercicio.propio(id, nombre, grupo)`; getter `grupo` | RF-3, RF-4 |
| `models/unidades.dart` | `enum UnidadPeso { kg, lb }`, `enum UnidadMedida { cm, inch }` (`in` es palabra reservada) | RF-27 |
| `models/preferencias.dart` | `@freezed Preferencias(unidadPeso = kg, unidadMedida = cm)` | RF-28 |
| `texto.dart` | `normalizar(texto)`: quita los espacios de los extremos, pasa a minúsculas y quita tildes y diacríticos (á→a, ç→c, ñ→n, ü→u…); `sonEquivalentes(a, b)`; `contiene(texto, consulta)` | RF-8, RF-18 |
| `catalogo.dart` | `catalogoVisible(...)` y `compararNombres(a, b)` (§4.1) | RF-5, RF-7–RF-10 |
| `validaciones_ejercicio.dart` | `validarNombreEjercicio(...)` → `ErrorNombre?` (`vacio`, `demasiadoLargo`, `repetido`); `validarGrupo(GrupoMuscular?)` → `bool` (§4.2) | RF-16–RF-19 |
| `unidades.dart` | Conversiones, redondeo y lectura de números (§4.3) | RF-31–RF-35 |

En esta spec ninguna función depende de la fecha, así que no hay "hoy" ni reloj inyectado.

### Data
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `data/services/database/app_database.dart` | `AppDatabase` (drift), tablas de §7, `schemaVersion = 1`, `MigrationStrategy` (crear + sembrar en `onCreate`; en `beforeOpen` insertar los predefinidos que falten y activar `foreign_keys`) | RF-3, RF-30, RNF-2 |
| `data/repositories/ejercicio_repository.dart` | Contrato: `listar()` (no archivados), `obtener(id)`, `crear(nombre, grupo)`, `editar(id, nombre, grupo)`, `estaEnUso(id)`, `borrar(id) → ResultadoBorrado { eliminado, archivado }`. Todo `Future<Result<T>>` | RF-3, RF-7, RF-15, RF-22, RF-23, RF-25 |
| `data/repositories/ejercicio_repository_drift.dart` | Implementación: `EjercicioRow` ↔ `Ejercicio`. Guarda el nombre sin espacios en los extremos. Si `editar` o `borrar` recibe un predefinido, devuelve `Result.error` (red de seguridad de RF-25). `borrar` hace en una transacción "si está en uso → archivar, si no → eliminar". `estaEnUso` en esta spec devuelve siempre `false`: las specs 002 y 003 añadirán las consultas a sus tablas | RF-22, RF-23, RF-25, RF-26 |
| `data/repositories/preferencias_repository.dart` | Contrato: `obtener()`, `guardarUnidadPeso(u)`, `guardarUnidadMedida(u)` | RF-27–RF-30 |
| `data/repositories/preferencias_repository_drift.dart` | Fila única (`id = 1`); si no existe, devuelve los valores por defecto (kg, cm) | RF-28, RF-29 |

### UI
| Archivo | Responsabilidad | RF |
| --- | --- | --- |
| `ui/home/widgets/home_screen.dart` | `Scaffold` con `NavigationBar` (Ejercicios, Ajustes) e `IndexedStack`; índice inicial 0. El índice de la pestaña es estado efímero de UI (`StatefulWidget`, sin Cubit). Al seleccionar una pestaña se llama a `cargar()` de su Cubit para que lea las preferencias al día (base de RF-29 para las specs siguientes) | RF-1, RF-2, RF-29 |
| `ui/ejercicios/view_model/ejercicios_state.dart` | `@freezed EjerciciosState { status (loading/ready/error), ejercicios, consulta = '', grupo (null = Todos), nombres (Map), secciones }` | RF-5–RF-11 |
| `ui/ejercicios/view_model/ejercicios_cubit.dart` | `cargar()`, `buscar(texto)`, `filtrar(grupo?)`, `actualizarNombres(map)`. Tras cada cambio recalcula `secciones` con `catalogoVisible` | RF-5–RF-11 |
| `ui/ejercicios/widgets/ejercicios_screen.dart` | Buscador, `ChoiceChip`s de filtro (Todos + 8 grupos), lista por secciones, etiqueta **Propio**, `EstadoVacio` si no hay `secciones`, `EstadoError` si falla la carga, FAB **Añadir ejercicio**. En `didChangeDependencies` pasa al Cubit `nombresPredefinidos(l10n)` (también al cambiar el idioma). Tocar un propio → `await pushNamed(ejercicioForm, id)` → `cargar()`. Tocar un predefinido → `onTap: null` | RF-4–RF-14 |
| `ui/ejercicio_form/view_model/ejercicio_form_state.dart` | `@freezed { status (cargando/listo/guardando/guardado/borrado/error), id?, nombre, grupo?, enUso, errorNombre?, errorGrupo, fallo? (guardar/borrar/cargar) }` | RF-13–RF-26 |
| `ui/ejercicio_form/view_model/ejercicio_form_cubit.dart` | `cargar(id?)` (si hay id: obtiene el ejercicio y `estaEnUso`), `cambiarNombre`, `cambiarGrupo` (cada uno borra su error), `guardar(nombresPredefinidos)`, `borrar()` | RF-13–RF-26 |
| `ui/ejercicio_form/widgets/ejercicio_form_screen.dart` | Pantalla completa (sin barra inferior): `TextField` Nombre (sin `maxLength`, para que se vea el error de RF-17), selector de grupo, **Guardar**; en edición, **Borrar** → diálogo de confirmación (con el aviso de "en uso" si `enUso`). `BlocListener`: `guardado`/`borrado` → `Navigator.pop`; `fallo` → `SnackBar` con el texto de error, sin tocar los campos | RF-13–RF-26 |
| `ui/ajustes/view_model/ajustes_state.dart` | `@freezed { status, preferencias, fallo }` | RF-27–RF-29 |
| `ui/ajustes/view_model/ajustes_cubit.dart` | `cargar()`, `cambiarUnidadPeso(u)`, `cambiarUnidadMedida(u)` (guardar → `cargar()`; si falla, emite `fallo` y conserva la selección anterior) | RF-27–RF-30, RC-1 |
| `ui/ajustes/widgets/ajustes_screen.dart` | Dos `SegmentedButton` (Peso: kg/lb; Medidas: cm/in) con la opción actual marcada; `SnackBar` si falla | RF-27 |

Se borra `test/widget_test.dart` (prueba del contador de la plantilla).

## 4. Algoritmos (pseudocódigo)

### 4.1 Catálogo visible (`catalogo.dart`)
```
compararNombres(a, b):
  c = normalizar(a).compareTo(normalizar(b))
  devolver c != 0 ? c : a.compareTo(b)        // desempate estable

catalogoVisible(ejercicios, nombreDe: Ejercicio → String, consulta, grupo?):
  q = normalizar(consulta)                      // "   " → "" → sin filtro de texto
  filtrados = ejercicios donde
      (grupo == null o e.grupo == grupo) y
      (q vacío o normalizar(nombreDe(e)).contains(q))
  secciones = []
  para g en GrupoMuscular.values:               // orden de la spec
     lista = filtrados con grupo g, ordenada por compararNombres(nombreDe(x), nombreDe(y))
     si lista no vacía: añadir (g, [(e, nombreDe(e)) para e en lista])
  devolver secciones                            // [] → la UI muestra EstadoVacio (RF-11)
```
Los archivados no llegan (el repositorio no los devuelve); `catalogoVisible` también los ignoraría si llegaran (RF-7).

### 4.2 Validación del nombre (`validaciones_ejercicio.dart`)
```
validarNombreEjercicio(nombre, nombresOcupados):
  limpio = nombre.trim()
  si limpio vacío → vacio                                   // RF-16
  si limpio.characters.length > 40 → demasiadoLargo         // RF-17 (grafemas: un emoji = 1)
  si algún n en nombresOcupados con sonEquivalentes(n, limpio) → repetido   // RF-18
  devolver null
```
El Cubit del formulario arma `nombresOcupados` = nombres de los propios no archivados **menos el que se edita** + los 35 nombres predefinidos en el idioma activo (los recibe de la pantalla). Valida nombre y grupo a la vez y muestra los dos errores si los hay.

### 4.3 Unidades (`unidades.dart`)
```
const kgPorLb = 0.45359237; const cmPorIn = 2.54          // RF-31
redondear(v, decimales) = (v * 10^decimales).round() / 10^decimales

aKg(valor, unidad)  = redondear(unidad == lb ? valor * kgPorLb : valor, 2)   // RF-32
aCm(valor, unidad)  = redondear(unidad == inch ? valor * cmPorIn : valor, 2)
desdeKg(kg, unidad) = unidad == lb ? kg / kgPorLb : kg                       // sin redondear
desdeCm(cm, unidad) = unidad == inch ? cm / cmPorIn : cm

leerNumero(texto) -> double?:                                                // RF-34
  t = texto.trim()
  si no coincide con ^\d+([.,]\d{1,2})?$ → null      // rechaza -5, 22,555, 20kg, 1.000,5, ",5"
  devolver double.parse(t con ',' → '.')
```
Formato (en `utils/formatters.dart`, RF-33): `v = redondear(desdeKg(kg, u), 1)` → `NumberFormat.decimalPattern(locale)` con `maximumFractionDigits = 1`, `minimumFractionDigits = 0` y sin agrupar miles → `"$texto $simbolo"`.

Por qué se cumple RF-35: guardar con 2 decimales introduce como mucho 0,005 kg de error (0,011 lb) o 0,005 cm (0,002 in), menos que la mitad del decimal mostrado (0,05). El test lo comprueba con todos los valores de 0 a 1000 en pasos de 0,1.

### 4.4 Borrado (Cubit del formulario + repositorio)
```
pantalla: Borrar → diálogo (título con el nombre; aviso extra si state.enUso) → Cancelar: nada (RF-24)
cubit.borrar(): status = guardando → repo.borrar(id)
   Ok(eliminado | archivado) → status = borrado → la pantalla hace pop → el catálogo llama a cargar()
   Error → fallo = borrar (SnackBar), los campos se conservan (RF-26)
repo.borrar(id) en transacción: si es predefinido → error; si estaEnUso → archivado = true; si no → DELETE
```

### 4.5 Siembra de predefinidos (base de datos)
```
onCreate: createAll(); insertar los 35 EjercicioPredefinido (clave = name, grupo)
beforeOpen: para cada EjercicioPredefinido sin fila con esa clave → insertar   // idempotente; permite añadir predefinidos en versiones futuras sin migración
```

## 5. Interfaz

- **Ruta `/` (HomeScreen)**: `MultiBlocProvider` en `AppRouter` con `getIt<EjerciciosCubit>()..cargar()` y `getIt<AjustesCubit>()..cargar()`. La barra inferior es la de RF-1. Las specs siguientes añadirán pestañas aquí.
- **Ruta `/ejercicio` (EjercicioFormScreen)**: argumento `int?` (null = nuevo). `BlocProvider` con `getIt<EjercicioFormCubit>()..cargar(id)`. Se abre con `Navigator.pushNamed` desde el catálogo, por encima de la barra inferior. Volver sin guardar = `pop` sin cambios (RF-20).
- **Estados en pantalla**: `loading` → indicador de progreso; `error` → `EstadoError` con Reintentar; `ready` sin secciones → `EstadoVacio` (RF-11).
- **DI** (`setupDependencies`): `AppDatabase(driftDatabase(name: 'gym_coach'))`, `EjercicioRepository` → `EjercicioRepositoryDrift`, `PreferenciasRepository` → `PreferenciasRepositoryDrift` (lazy singletons); `EjerciciosCubit`, `EjercicioFormCubit`, `AjustesCubit` (factories).
- **Idioma**: `localeResolutionCallback` elige es/pt/en por código de idioma (`pt_BR` → pt) y, si no, `en`. Los nombres de grupos y de predefinidos salen del ARB a través de `textos_dominio.dart`.

## 6. Textos nuevos en los ARB (es, pt, en)

Los textos de la tabla de la spec, con estas claves:

- Navegación y catálogo: `navEjercicios`, `navAjustes`, `ejerciciosBuscar`, `ejerciciosFiltroTodos`, `ejerciciosEtiquetaPropio`, `ejerciciosAnadir`, `ejerciciosSinResultados`.
- Formulario: `ejercicioFormTituloNuevo`, `ejercicioFormTituloEditar`, `ejercicioFormNombre`, `ejercicioFormGrupo`, `ejercicioFormErrorNombreVacio`, `ejercicioFormErrorNombreLargo`, `ejercicioFormErrorNombreRepetido`, `ejercicioFormErrorGrupo`, `ejercicioBorrarTitulo` (placeholder `{nombre}`), `ejercicioBorrarAvisoEnUso`.
- Comunes: `comunGuardar`, `comunBorrar`, `comunCancelar`, `comunErrorGuardar`, `comunErrorBorrar`.
- Ajustes: `ajustesUnidadPeso`, `ajustesUnidadMedida`, `unidadKg`, `unidadLb`, `unidadCm`, `unidadIn` (`kg`/`lb`/`cm`/`in` en los tres idiomas).
- Grupos (8): `grupoPecho` … `grupoAbdomen`.
- Predefinidos (35): `ejercicio` + clave en UpperCamelCase (`ejercicioPressBanca`, `ejercicioRemoPoleaBaja`…), con los nombres del anexo.
- **Nuevos, no definidos en la spec** (los necesita RC-1/RC-2 para el error de carga; **revísalos**):
  - `comunErrorCargar`: "No se pudieron cargar los datos." / "Não foi possível carregar os dados." / "Couldn't load the data."
  - `comunReintentar`: "Reintentar" / "Tentar novamente" / "Try again"
- `appTitle`: "GymCoach" en los tres.

## 7. Base de datos (drift)

Primera versión: `schemaVersion = 1`, sin migraciones (no hay datos anteriores).

- **`ejercicios`** (`EjercicioRow`): `id` (autoincrement), `clave` (texto, nullable, **único**: nombre del `EjercicioPredefinido`), `nombre` (texto, nullable: solo propios), `grupo` (`textEnum<GrupoMuscular>`), `archivado` (bool, por defecto `false`). `CHECK ((clave IS NULL) <> (nombre IS NULL))`: cada fila es un predefinido o un propio.
- **`preferencias`** (`PreferenciaRow`): `id` (entero, siempre 1, clave primaria), `unidadPeso` (`textEnum<UnidadPeso>`), `unidadMedida` (`textEnum<UnidadMedida>`). El campo `objetivo` de la especificación global se añadirá con la spec 008 (con su migración).
- Se guarda el **esquema v1** con `drift_dev schema dump` en `drift_schemas/` para poder probar las migraciones de las specs siguientes.

## 8. Supabase y Edge Function

Sin cambios.

## 9. Tests (se escriben primero)

| Test | Qué comprueba | RF |
| --- | --- | --- |
| `test/domain/texto_test.dart` | `normalizar`: mayúsculas, tildes (á, ã, ç, ñ, ü), espacios en los extremos, espacios interiores conservados; `sonEquivalentes('Remo Pájaro', ' remo pajaro ')` | RF-8, RF-18 |
| `test/domain/catalogo_test.dart` | Orden de grupos; orden alfabético con tildes; grupos vacíos ocultos; búsqueda `press`/`pajaro`/`   `; filtro; búsqueda + filtro; sin resultados → `[]`; los archivados no aparecen | RF-5, RF-7–RF-11 |
| `test/domain/ejercicio_predefinido_test.dart` | 35 valores; claves únicas; reparto por grupo igual al anexo | RF-3 |
| `test/domain/validaciones_ejercicio_test.dart` | Vacío, solo espacios, 40 y 41 caracteres (sin contar espacios de los extremos), emoji compuesto = 1, repetido contra propio y contra predefinido, sin distinguir mayúsculas ni tildes, editar sin cambiar el nombre, grupo nulo | RF-16–RF-19 |
| `test/domain/unidades_test.dart` | Factores exactos; `100 lb → 45,36 kg`, `15 in → 38,10 cm`, `80 kg → 80,00`; 0; `leerNumero` (coma, punto, espacios, `-5`, `22,555`, `20kg`, `1.000,5`, `,5`); ida y vuelta de 0 a 1000 en pasos de 0,1 en lb e in | RF-31, RF-32, RF-34, RF-35 |
| `test/utils/formatters_test.dart` | `45,36 kg` → `100 lb` / `45,4 kg`; `38,10 cm` → `15 in`; `22,5` en es y pt, `22.5` en en; `0 kg` / `0 lb` | RF-33 |
| `test/data/repositories/ejercicio_repository_drift_test.dart` (BD en memoria) | Una BD nueva tiene los 35 predefinidos; reabrir no duplica; `beforeOpen` repone un predefinido que falta; crear/editar/obtener propio (nombre sin espacios de los extremos); `listar` excluye una fila con `archivado = true`; `borrar` elimina si no está en uso; editar o borrar un predefinido → `Result.error`; BD cerrada → `Result.error` | RF-3, RF-7, RF-15, RF-22, RF-25, RF-26 |
| `test/data/repositories/preferencias_repository_drift_test.dart` | Por defecto kg/cm; guardar cada unidad por separado; **persistencia**: BD en un archivo temporal, cerrar, reabrir y leer; las unidades no tocan la tabla de ejercicios | RF-28–RF-30 |
| `test/ui/ejercicios/view_model/ejercicios_cubit_test.dart` (repositorio fake) | `loading → ready`; `loading → error`; `buscar`/`filtrar` recalculan `secciones`; `actualizarNombres` reordena | RF-5–RF-11 |
| `test/ui/ejercicio_form/view_model/ejercicio_form_cubit_test.dart` | Nuevo vacío; editar carga datos y `enUso`; errores de nombre y grupo a la vez; editar sin cambiar el nombre no da repetido; guardar Ok → `guardado`; guardar Error → `fallo` y conserva nombre y grupo; borrar → `borrado` (fake con `eliminado` y con `archivado`); borrar Error → `fallo` | RF-13–RF-26 |
| `test/ui/ajustes/view_model/ajustes_cubit_test.dart` | Carga; cambiar peso y medida por separado; error al guardar conserva la selección anterior | RF-27–RF-29, RC-1 |
| `test/ui/home/widgets/home_screen_test.dart` | Dos pestañas; empieza en Ejercicios; tocar Ajustes la muestra y la marca | RF-1, RF-2 |
| `test/ui/ejercicios/widgets/ejercicios_screen_test.dart` | En `es` y en `pt`: nombres predefinidos traducidos, etiqueta Propio, mensaje sin resultados; tocar un predefinido no navega; tocar un propio y el FAB abren el formulario | RF-4, RF-6, RF-11–RF-14 |
| `test/ui/ejercicio_form/widgets/ejercicio_form_screen_test.dart` | Errores visibles junto a los campos; diálogo con el nombre; aviso "en uso" solo cuando toca; Cancelar no borra; SnackBar de error sin perder el texto | RF-16–RF-24, RF-26 |
| `test/ui/ajustes/widgets/ajustes_screen_test.dart` | Opciones marcadas según preferencias; tocar `lb` llama al Cubit | RF-27 |
| `test/ui/core/ui/textos_dominio_test.dart` | Los 35 nombres y los 8 grupos existen y no están vacíos en es, pt y en; dentro de cada idioma no hay dos predefinidos equivalentes; un móvil en alemán resuelve a `en` | RF-3, RF-4, RC-3, RNF-5 |

Fakes escritos a mano en `test/fakes/` (`fake_ejercicio_repository.dart`, `fake_preferencias_repository.dart`), con la opción de devolver un error. Los Cubits se prueban con `cubit.stream` + `emitsInOrder` (sin `bloc_test`).

## 10. Decisiones (con la alternativa descartada)

- **D-1. Los nombres predefinidos van en los ARB** (clave = valor del enum), como dicen las reglas del proyecto. La pantalla pasa al Cubit un mapa `EjercicioPredefinido → nombre` al cargar y al cambiar de idioma. *Descartado:* una tabla de nombres en Dart dentro de `domain/`. Sería más sencilla de usar desde los Cubits, pero sacaría textos de la interfaz de los ARB.
- **D-2. Los predefinidos se guardan en la tabla `ejercicios`** (con `clave`), no solo en código. Así las rutinas y las series (specs 002 y 003) referencian cualquier ejercicio con un `id`. *Descartado:* ids negativos o claves de texto mezcladas con ids de propios.
- **D-3. Se cuentan los caracteres con `characters` (grafemas)** para cumplir el caso límite "cada carácter visible cuenta como uno", y se permite ese paquete en `domain/`. **Decisión del autor:** añadirlo como dependencia directa (ya viene con Flutter) y aceptar esa excepción a "domain solo importa `dart:` y `freezed_annotation`". *Alternativa:* contar `runes`, sin dependencia, pero un emoji compuesto (👨‍👩‍👧) contaría como 5 y habría que cambiar la spec.
- **D-4. Ordenar y buscar con texto normalizado** (sin tildes ni mayúsculas; ñ → n y ç → c), con desempate por el texto original. Dart no tiene ordenación por idioma (collation) sin paquetes. *Consecuencia:* "Año" y "Ano" se consideran equivalentes, y la ñ se ordena como n. Ningún predefinido tiene ñ. *Descartado:* un paquete de collation (dependencia nueva).
- **D-5. Preferencias en una tabla drift de una fila**, no en `shared_preferences`. Así no hay dependencia nueva y la base de datos sigue siendo la única fuente de verdad.
- **D-6. Enums guardados como texto** (`textEnum`): reordenar o añadir valores no corrompe los datos. *Descartado:* `intEnum`.
- **D-7. El repositorio decide eliminar o archivar** dentro de una transacción (`borrar` → `eliminado | archivado`). La regla vive junto a los datos y es atómica. En esta spec `estaEnUso` siempre devuelve `false` porque aún no hay rutinas ni entrenamientos. **El camino "archivar" del repositorio se prueba con la spec 002**, cuando existan usos. En la 001 se prueban el diálogo y el Cubit con un fake que devuelve `archivado`, y RF-7 con una fila archivada insertada en el test.
- **D-8. Los números se muestran sin separador de miles** (`1000 lb`), igual que se escriben (RF-34 no acepta separadores de miles). *Descartado:* `1.000 lb`. Sería más fiel al formato del idioma, pero distinto de lo que se escribe.
- **D-9. La pestaña es estado efímero de UI** (`StatefulWidget`), sin Cubit propio. Al cambiar de pestaña se llama a `cargar()` del Cubit de esa pestaña. Las specs siguientes reciben así las unidades al día sin streams.
- **D-10. Los errores del formulario solo aparecen al tocar Guardar**, y cada uno se borra al modificar su campo. *Descartado:* validar en cada pulsación, que marca error en cuanto se empieza a escribir.

## 11. Verificación

**Cubierto por tests automáticos:** todas las reglas (texto, catálogo, validaciones, unidades, formato), los repositorios (siembra, CRUD, archivado excluido, persistencia de preferencias), los Cubits y lo esencial de cada pantalla en `es` y `pt`.

**Lo que debe probar el autor a mano** (de aquí salen los ⏸):
1. **Tras el catálogo (solo lectura):** abrir la app en Android o iOS. Se ve la barra inferior y el catálogo agrupado. Cambiar el idioma del móvil a portugués, inglés y alemán (este último debe mostrarse en inglés). Probar la búsqueda (`press`, `pajaro`) y el filtro. Revisar que los 35 nombres se leen bien en los tres idiomas. *Por qué:* los nombres y el aspecto en un móvil real no se comprueban con tests, y conviene verlos antes de construir el formulario encima.
2. **Al final:** crear un ejercicio propio y comprobar cada error (vacío, 41 caracteres, `press de BANCA`, sin grupo). Editarlo, borrarlo (cancelar y confirmar). Cambiar a lb e in, cerrar la app del todo, volver a abrirla y comprobar que se conservan. Crear un propio, cerrar y reabrir la app, y comprobar que sigue ahí. *Por qué:* la persistencia real en el dispositivo y los diálogos nativos solo se ven en el móvil.

Antes de cada ⏸: `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## 12. Cobertura de requisitos

| Requisito | Dónde se cumple |
| --- | --- |
| RF-1, RF-2 | `HomeScreen`, `main.dart` |
| RF-3 | `EjercicioPredefinido`, siembra en `AppDatabase`, ARB |
| RF-4–RF-12 | `catalogo.dart`, `texto.dart`, `EjerciciosCubit`, `EjerciciosScreen`, `textos_dominio.dart` |
| RF-13–RF-26 | `validaciones_ejercicio.dart`, `EjercicioRepository`, `EjercicioFormCubit`, `EjercicioFormScreen` |
| RF-27–RF-30 | `Preferencias`, `PreferenciasRepository`, `AjustesCubit`, `AjustesScreen`, `HomeScreen` (recarga al cambiar de pestaña) |
| RF-31–RF-35 | `domain/unidades.dart`, `utils/formatters.dart` |
| RNF-1, RNF-2 | Solo drift local; test de persistencia con archivo |
| RNF-3 | `buscar()` en cada `onChanged` |
| RNF-4 | Tests de §9 |
| RNF-5, RC-3 | ARB es/pt/en, `flutter_localizations`, `localeResolutionCallback`, `textos_dominio_test` |
| RC-1 | `Result<T>`, `fallo` en los estados y `SnackBar`, campos conservados |
| RC-2 | `EstadoVacio` (RF-11) y `EstadoError` |
| RC-4 | `unidades.dart` + `formatters.dart` (los campos de entrada llegan en 002, 003, 005 y 006) |
| RC-5 | Diálogo de confirmación (RF-21) |
| RC-6 | No aplica (sin coach en esta spec) |
