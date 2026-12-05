# Tareas — Spec 001: Ejercicios y ajustes
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## Bloque A — Catálogo de solo lectura y ajustes de unidades funcionando en el móvil

- [x] **T1. Base del proyecto: dependencias, l10n, `Result<T>` y tema.** RC-3
  - Añadir las dependencias aprobadas (plan §2) y quitar `cupertino_icons`. Crear `l10n.yaml` y los tres ARB con `appTitle` y los textos comunes (`comun*`, `nav*`). Crear `utils/result.dart`, `ui/core/themes/app_theme.dart` y `dimens.dart`, y la función que elige el idioma (es/pt/en; cualquier otro → en).
  - Tests: `test/utils/result_test.dart` (`Ok` y `Error` con `switch`); `test/l10n/resolver_idioma_test.dart` (`es_ES` → es, `pt_BR` → pt, `en_US` → en, `de_DE` → en, sin idioma → en).
  - Hecho cuando: `flutter pub get` y `flutter gen-l10n` terminan sin errores, los tres ARB tienen las mismas claves y los tests pasan.

- [x] **T2. Dominio del catálogo: modelos, texto normalizado y catálogo visible.** RF-3, RF-5, RF-7, RF-8, RF-9, RF-10
  - Crear `GrupoMuscular`, `EjercicioPredefinido` (35 valores con su grupo), `Ejercicio` (`@freezed` sealed), `domain/texto.dart` y `domain/catalogo.dart` (plan §4.1). Ejecutar `build_runner`.
  - Tests: `test/domain/texto_test.dart`, `test/domain/ejercicio_predefinido_test.dart` (35, claves únicas, reparto por grupo del anexo) y `test/domain/catalogo_test.dart` (orden de grupos, orden alfabético con tildes, grupos vacíos ocultos, `press`, `pajaro`, consulta de solo espacios, filtro, búsqueda + filtro, sin resultados, archivados fuera).
  - Hecho cuando: los tres archivos de test pasan y `lib/domain/` no importa Flutter, drift ni paquetes distintos de `freezed_annotation` y `characters`.

- [x] **T3. Dominio de validaciones y unidades, y formateador.** RF-16, RF-17, RF-18, RF-19, RF-31, RF-32, RF-33, RF-34, RF-35, RC-4
  - Crear `domain/validaciones_ejercicio.dart` (plan §4.2), `domain/models/unidades.dart`, `domain/models/preferencias.dart`, `domain/unidades.dart` (plan §4.3) y `utils/formatters.dart`.
  - Tests: `test/domain/validaciones_ejercicio_test.dart` (vacío, solo espacios, 40 y 41 caracteres, emoji compuesto = 1, repetido contra propio y predefinido sin distinguir mayúsculas ni tildes, grupo nulo); `test/domain/unidades_test.dart` (ejemplos de la spec, `leerNumero` con los casos válidos y no válidos, ida y vuelta de 0 a 1000 en pasos de 0,1 en lb e in); `test/utils/formatters_test.dart` (`100 lb`, `45,4 kg`, `15 in`, `22,5` en es/pt y `22.5` en en, `0 kg`).
  - Hecho cuando: los tres archivos de test pasan.

- [x] **T4. Base de datos y repositorios drift.** RF-3, RF-7, RF-15, RF-22, RF-25, RF-26, RF-28, RF-29, RF-30, RNF-2
  - Crear `AppDatabase` (tablas `ejercicios` y `preferencias`, `schemaVersion = 1`, siembra en `onCreate` y `beforeOpen`, plan §4.5 y §7), los contratos `EjercicioRepository` y `PreferenciasRepository` y sus implementaciones drift. Guardar el esquema v1 en `drift_schemas/`.
  - Tests (BD en memoria y un archivo temporal para la persistencia): `test/data/repositories/ejercicio_repository_drift_test.dart` y `test/data/repositories/preferencias_repository_drift_test.dart` con los casos del plan §9.
  - Hecho cuando: los dos archivos de test pasan y existe `drift_schemas/` con el esquema v1.

- [x] **T5. Textos del dominio en los tres idiomas.** RF-3, RF-4, RNF-5, RC-3
  - Añadir a los tres ARB los 8 grupos y los 35 predefinidos del anexo, y crear `ui/core/ui/textos_dominio.dart` (`nombreGrupo`, `nombrePredefinido` con switch exhaustivo, `nombresPredefinidos`).
  - Tests: `test/ui/core/ui/textos_dominio_test.dart` (en es, pt y en: los 35 nombres y los 8 grupos existen y no están vacíos, y no hay dos predefinidos equivalentes dentro del mismo idioma).
  - Hecho cuando: el test pasa en los tres idiomas y `flutter gen-l10n` no avisa de claves que falten.

- [x] **T6. Cubits del catálogo y de los ajustes.** RF-5, RF-6, RF-7, RF-8, RF-9, RF-10, RF-11, RF-27, RF-28, RF-29, RC-1
  - Crear `EjerciciosState`/`EjerciciosCubit` (`cargar`, `buscar`, `filtrar`, `actualizarNombres`) y `AjustesState`/`AjustesCubit` (`cargar`, `cambiarUnidadPeso`, `cambiarUnidadMedida`). Crear los fakes en `test/fakes/`.
  - Tests: `test/ui/ejercicios/view_model/ejercicios_cubit_test.dart` (`loading → ready`, `loading → error`, búsqueda, filtro y cambio de nombres recalculan `secciones`) y `test/ui/ajustes/view_model/ajustes_cubit_test.dart` (carga, cambios por separado, error que conserva la selección anterior).
  - Hecho cuando: los dos archivos de test pasan.

- [x] **T7. Pantallas del catálogo y de los ajustes.** RF-4, RF-6, RF-11, RF-12, RF-27, RNF-3, RC-2
  - Crear `EstadoVacio`, `EstadoError`, `EjerciciosScreen` (buscador, chips de filtro, secciones, etiqueta Propio, mensaje sin resultados y botón Añadir ejercicio, todavía sin navegar) y `AjustesScreen` (dos `SegmentedButton` y `SnackBar` de error).
  - Tests: `test/ui/ejercicios/widgets/ejercicios_screen_test.dart` (en es y pt: nombres traducidos, etiqueta Propio, mensaje sin resultados, error con Reintentar, tocar un predefinido no navega) y `test/ui/ajustes/widgets/ajustes_screen_test.dart` (opciones marcadas, tocar `lb` cambia la unidad).
  - Hecho cuando: los dos archivos de test pasan.

- [x] **T8. Arranque de la app: DI, router y barra inferior.** RF-1, RF-2, RF-29
  - Crear `config/dependencies.dart`, `routing/route_names.dart` y `routing/app_router.dart` (ruta `/`), `HomeScreen` (`NavigationBar` + `IndexedStack`, recarga del Cubit al cambiar de pestaña) y el nuevo `main.dart`. Borrar `test/widget_test.dart` de la plantilla.
  - Tests: `test/ui/home/widgets/home_screen_test.dart` (dos pestañas, empieza en Ejercicios, tocar Ajustes la muestra y la marca).
  - Hecho cuando: el test pasa y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** ejecutar `flutter run` en Android o iOS.
    1. Debe verse la barra inferior y el catálogo de 35 ejercicios agrupado de Pecho a Abdomen.
    2. Buscar `press` (salen solo los press) y `pajaro` (sale Pájaros), y filtrar por Piernas.
    3. Cambiar el idioma del móvil a portugués, inglés y alemán: los nombres cambian, y en alemán se ve en inglés. Revisar que los 35 nombres se leen bien.
    4. En Ajustes, elegir `lb` e `in`, cerrar la app del todo y volver a abrirla: siguen marcados `lb` e `in`.

    Por qué: el aspecto, las traducciones y la persistencia real en el dispositivo no se comprueban con tests, y conviene verlos antes de construir el formulario encima.

## Bloque B — Ejercicios propios: crear, editar y borrar

- [x] **T9. Cubit del formulario de ejercicio.** RF-13, RF-14, RF-15, RF-16, RF-17, RF-18, RF-19, RF-22, RF-23, RF-26, RC-1
  - Crear `EjercicioFormState`/`EjercicioFormCubit` (`cargar(id?)`, `cambiarNombre`, `cambiarGrupo`, `guardar(nombresPredefinidos)`, `borrar()`), plan §4.2 y §4.4.
  - Tests: `test/ui/ejercicio_form/view_model/ejercicio_form_cubit_test.dart` (nuevo vacío; edición con datos y `enUso`; errores de nombre y grupo a la vez; editar sin cambiar el nombre no da repetido; guardar con éxito o con error, conservando los campos; borrar → `eliminado` y `archivado`; error al borrar).
  - Hecho cuando: el test pasa.

- [x] **T10. Pantalla del formulario y navegación desde el catálogo.** RF-12, RF-13, RF-14, RF-16, RF-17, RF-18, RF-19, RF-20, RF-21, RF-22, RF-23, RF-24, RF-25, RF-26, RC-5
  - Crear `EjercicioFormScreen` (campos, Guardar, Borrar con diálogo y aviso de "en uso", `BlocListener` para cerrar o mostrar el `SnackBar`). Añadir la ruta `/ejercicio` y su Cubit a la DI. En el catálogo, el botón Añadir y tocar un propio abren el formulario y recargan al volver.
  - Tests: `test/ui/ejercicio_form/widgets/ejercicio_form_screen_test.dart` (errores junto a los campos; diálogo con el nombre; aviso de "en uso" solo cuando toca; Cancelar no borra; `SnackBar` sin perder el texto). Ampliar `ejercicios_screen_test.dart`: el botón Añadir y tocar un propio abren el formulario; tocar un predefinido no.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** ejecutar `flutter run` en Android o iOS.
    1. Tocar **Añadir ejercicio** y luego **Guardar** sin rellenar nada: aparecen los dos errores.
    2. Probar un nombre de 41 caracteres (error de longitud) y `press de BANCA` (error de repetido).
    3. Crear "Remo T" en Espalda: aparece en Espalda con la etiqueta Propio.
    4. Editarlo: cambiar el grupo a Hombros y comprobar que cambia de sección.
    5. Cerrar la app del todo y volver a abrirla: "Remo T" sigue ahí.
    6. Tocar **Borrar**, luego **Cancelar** (sigue ahí), luego **Borrar** y confirmar (desaparece).
    7. Volver atrás sin guardar desde un formulario nuevo: no se crea nada.

    Por qué: es el último punto de la spec, y los diálogos, el teclado y la persistencia real de los ejercicios propios solo se ven en el móvil.

## Bloque C — Selector de idioma en Ajustes (cambio del 2026-12-05, plan §13)

- [x] **T11. Idioma guardado en las preferencias: dominio, base de datos v3 y repositorio.** RF-37, RF-38, RF-39
  - Crear `domain/models/idioma.dart` (`enum Idioma { sistema, es, pt, en }`) y añadir `idioma` a `Preferencias` (por defecto `sistema`). Añadir `localeElegido(Idioma)` en `l10n/resolver_idioma.dart`. Columna `idioma` en `preferencias` (`textEnum`, `DEFAULT 'sistema'`), `schemaVersion` 3 con `addColumn` en `onUpgrade`, `drift_schema_v3.json` y `test/generated_migrations/` regenerados. `PreferenciasRepository.guardarIdioma` y lectura del idioma en `obtener`. Actualizar el fake.
  - Tests: ampliar `test/l10n/resolver_idioma_test.dart` (`sistema` → `null`; es/pt/en → su `Locale`; francés con `resolverIdioma` → inglés); `preferencias_repository_drift_test.dart` (por defecto `sistema`; `guardarIdioma` persiste; cambiar el idioma no toca las unidades y al revés); `migracion_test.dart` (v2 → v3 con preferencias en lb/in, un ejercicio propio y una rutina con un día: todo igual e `idioma = sistema`; v1 → v3; el esquema coincide con el v3).
  - Hecho cuando: esos tests pasan junto con todos los anteriores.

- [x] **T12. Cubit del idioma en la raíz de la app y selector en Ajustes.** RF-36, RF-37, RF-38
  - Crear `ui/app/view_model/idioma_cubit.dart` + `idioma_state.dart` (`cargar`, `cambiar`; si falla la carga, `sistema`). `AppRouter.conProveedoresDeApp` con el `BlocProvider` de `IdiomaCubit`; `main.dart` lo usa y `GymCoachApp` pinta el `MaterialApp` con `locale: localeElegido(idioma)` (fondo del tema mientras carga; `onGenerateRoute` e `initialRoute` opcionales para los tests). `registerFactory<IdiomaCubit>`. Textos `ajustesIdioma`, `ajustesIdiomaSistema`, `idiomaEspanol`, `idiomaPortugues`, `idiomaIngles` en los tres ARB. En `AjustesScreen`, opción **Idioma** con `RadioGroup` + 4 `RadioListTile` y `SnackBar` si falla el guardado. Dar un `IdiomaCubit` con fake a los tests de Ajustes y Home.
  - Tests: `test/ui/app/view_model/idioma_cubit_test.dart` (cargar por defecto, guardado y con error; cambiar Ok; error que conserva el anterior y marca el fallo); `test/ui/app/gym_coach_app_test.dart` (con `sistema` y el idioma de prueba en francés sale en inglés; elegir Português y luego English cambia los textos al momento; los nombres de los idiomas no cambian; error de guardado con aviso y la opción anterior marcada); ampliar `ajustes_screen_test.dart` (4 opciones con la actual marcada; las unidades siguen igual).
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala la nueva versión **encima** de la actual, sin desinstalar (`flutter run --dart-define-from-file=env.json`).
    1. La app abre en el idioma del móvil, y tu rutina, tus ejercicios propios y tus unidades siguen igual.
    2. En **Ajustes → Idioma** sale marcada "Idioma del sistema". Elige **Português**: todo cambia al momento (barra inferior, Ajustes, la pestaña Rutina con "Semana", "Descanso" y los días, el catálogo con sus nombres y su orden). Abre **Editar rotina**: el selector de fecha y sus botones salen en portugués.
    3. Elige **English**: lo mismo en inglés. Abre el formulario de un ejercicio propio, toca **Delete** y cancela: el diálogo sale en inglés.
    4. Cierra la app del todo y ábrela: sigue en inglés.
    5. Vuelve a **Idioma del sistema** ("System language"): la app pasa al idioma del móvil. Con la app abierta, cambia el idioma del móvil a portugués y vuelve a la app: la sigue.

    Por qué: es la segunda migración con tus datos reales, y los textos propios de Flutter y el cambio de idioma del sistema solo se comprueban de verdad en el móvil.
