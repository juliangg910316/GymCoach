# Tareas — Spec 006: Medidas corporales
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado, con la tabla `medidas`, la versión 6 de la base de datos y el refactor de la 005 aprobados por el autor). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde, incluidos todos los tests de la 005.

## Bloque A — Medidas corporales completas

- [x] **T1. Dominio: zonas, medida, validación y cálculos; periodo genérico; formatos de medida.** RF-5, RF-7, RF-9, RF-11–RF-15, RF-18
  - Crea:
    - `domain/models/zona_medida.dart` (enum en el orden de la spec);
    - `domain/models/medida.dart`;
    - `domain/medidas_corporales.dart`, con `limitesMedida`, `validarMedida`, `validarSesion`, `resumenPorZona`, `historialDeZona` y `zonasOcupadas` (plan §4.1–§4.4);
    - `domain/periodo_grafica.dart`, con `PeriodoGrafica` y `enPeriodo<T>` (D-6).
  - `PeriodoPeso` pasa a llamarse `PeriodoGrafica` en toda la 005, y `registrosDelPeriodo` usa `enPeriodo`.
  - En `utils/formatters.dart`: `formatearMedidaEnUnidad`, `formatearCambioMedida`, `simboloMedida` y `formatearMedidaEditable`.
  - Tests:
    - `test/domain/medidas_corporales_test.dart`, con el ejemplo de la spec (plan §9);
    - `test/domain/periodo_grafica_test.dart`;
    - `formatters_test.dart`: signo, 0 e in;
    - `peso_corporal_test.dart` y los tests del Cubit de peso, adaptados al nombre nuevo.
  - Hecho cuando: esos tests pasan junto con todos los anteriores.

- [x] **T2. Base de datos v6 y migración.** RNF-5
  - Tabla `medidas` (`zona` textEnum, `dia`, `valor_cm > 0` en `customConstraints`, `UNIQUE(zona, dia)`).
  - `schemaVersion` 6 con `if (from < 6) createTable`.
  - Regenerar `drift_schema_v6.json` y `test/generated_migrations/`.
  - Tests: en `migracion_test.dart`:
    - v5 → v6 con un peso, el objetivo, un entrenamiento y una rutina: todo intacto y la tabla nueva vacía;
    - v1–v4 → v6.
  - Hecho cuando: los tests de migración pasan y `build_runner` no deja cambios pendientes.

- [x] **T3. Repositorio de medidas.** RF-13–RF-17, RF-21
  - `MedidaRepository` + `MedidaRepositoryDrift`, con `listar`, `guardarSesion` en una transacción, `guardar` con `sustituye` y `borrar` (plan §4.5).
  - `FakeMedidaRepository` y `registerLazySingleton<MedidaRepository>`.
  - Tests: `medida_repository_drift_test.dart`, con la BD en memoria (plan §9).
  - Hecho cuando: esos tests pasan.

- [x] **T4. Cubits de medidas y del detalle de una zona.** RF-5, RF-7–RF-9, RF-13, RF-15–RF-17, RF-19–RF-21
  - `ui/medidas/view_model/` (`MedidasState` + `MedidasCubit`) y `ui/zona_medida/view_model/` (`ZonaMedidaState` + `ZonaMedidaCubit`, con `sinMedidas`), según el plan §4.6.
  - Reloj inyectado, y `registerFactory` de los dos Cubits.
  - Tests: `medidas_cubit_test.dart` y `zona_medida_cubit_test.dart`, con el reloj fijo en el 22 de enero de 2026 y fakes.
  - Hecho cuando: esos tests pasan.

- [x] **T5. Pantalla Cuerpo con pestañas; Peso como pestaña; gráfica común.** RF-1–RF-4
  - `GraficaSerie` en `ui/core/ui/`, extraída de `GraficaPeso` (D-5); el peso la usa.
  - `PesoScreen` pasa a ser `PesoPestana`, con `editarPeso` y `editarObjetivo`.
  - `CuerpoScreen`:
    - `TabBar` **Peso** | **Medidas**;
    - el botón flotante y el menú ⋮ cambian según la pestaña;
    - la pestaña **Medidas**, por ahora con su estado de carga, vacío y error.
  - En el router y las rutas: `RouteNames.cuerpo = '/cuerpo'` sustituye a `pesoCorporal`, con un `MultiBlocProvider` para `PesoCubit` y `MedidasCubit`.
  - El botón de Hoy usa el tooltip **Cuerpo**.
  - ARB: `cuerpo*` y `medidasVacio`; se borra `pesoTitulo`.
  - Tests:
    - `cuerpo_screen_test.dart`: título, pestañas, cambio del botón y del menú, y en en;
    - `peso_screen_test.dart` pasa a `peso_pestana_test.dart`, con los 31 tests montados en Cuerpo;
    - `entrenamiento_screen_test.dart`: el botón **Cuerpo** abre `/cuerpo`.
  - Hecho cuando: esos tests pasan, también los 31 de la 005 sin cambiar lo que comprueban.

- [x] **T6. Lista de zonas en la pestaña Medidas.** RF-5, RF-6, RF-18–RF-20
  - `MedidasPestana`: `ListTile` por zona con la última medida, la fecha y los cambios; vacío; error con Reintentar. Al tocar una zona, abre `RouteNames.zonaMedida` y recarga al volver.
  - `nombreZona`. ARB: zonas y `medidasUltima` / `medidasDesdePrimera`.
  - Tests: `medidas_pestana_test.dart`:
    - lista del ejemplo en es, in («33,3 in») y en;
    - vacío;
    - error con Reintentar, con la pestaña Peso sin afectar;
    - tocar Cintura abre el detalle con su zona (ruta de prueba).
  - Hecho cuando: esos tests pasan.

- [x] **T7. Sesión de medidas.** RF-10–RF-14, RF-21, RNF-3
  - `DialogoSesionMedidas` a pantalla completa (D-7):
    - fecha hasta hoy;
    - 11 campos con su unidad y `TextInputAction.next`;
    - errores por campo y «Escribe al menos una medida.»;
    - confirmación de sustituir que nombra las zonas.
  - **Añadir medidas** en la pestaña. Si falla, `SnackBar` y el formulario vuelve a abrirse con lo escrito.
  - ARB: `medidasAnadir`, `medidasErrorRango`, `medidasNingunaEscrita` y `medidasSustituirPregunta`.
  - Tests: en `medidas_pestana_test.dart`:
    - ninguna escrita;
    - «Entre 5 y 300 cm» y en in «Entre 2 y 118,1 in»;
    - guardar 3 medidas en los toques de RNF-3;
    - sustituir solo Cintura: cancelar conserva lo escrito, aceptar guarda Cintura y Cuello;
    - un fallo vuelve a abrir el formulario con lo escrito;
    - con el teclado abierto no se desborda.
  - Hecho cuando: esos tests pasan.

- [x] **T8. Detalle de una zona: gráfica e historial.** RF-7–RF-9, RF-20
  - `ZonaMedidaScreen`: título con la zona, `SegmentedButton` de periodo, `GraficaSerie` o el mensaje de RF-8, e historial con las diferencias.
  - Ruta `RouteNames.zonaMedida` en `AppRouter`, con `ZonaMedidaCubit..cargar(zona)`.
  - ARB: `medidasGraficaSinDatos`.
  - Tests: `zona_medida_screen_test.dart`:
    - título;
    - `LineChart` en 30 días con 3 medidas;
    - mensaje con una sola medida;
    - historial 84,5 (−0,7) · 85,2 (−0,8) · 86;
    - en in;
    - error con Reintentar.
  - Hecho cuando: esos tests pasan.

- [x] **T9. Editar y borrar una medida.** RF-15–RF-17, RF-21
  - `DialogoMedida`, con fecha, valor, **Borrar** y confirmaciones de sustituir y de borrar con el nombre de la zona; `scrollable: true`.
  - En el detalle: tocar una medida la edita; si falla, `SnackBar` y el diálogo vuelve a abrirse.
  - Con `sinMedidas`, `pop` (D-10).
  - ARB: `medidasEditar` y `medidasBorrarPregunta`.
  - Tests: en `zona_medida_screen_test.dart`:
    - editar el valor;
    - cambiar la fecha a un día ocupado pide sustituir;
    - borrar con confirmación;
    - borrar la última medida cierra el detalle y la zona desaparece de la lista;
    - un fallo al guardar o borrar vuelve a abrir el diálogo;
    - con el teclado abierto no se desborda.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala **encima** de la versión actual (`flutter run --dart-define-from-file=env.json`).
    1. Tus pesos, tu objetivo, tus rutinas, tus entrenamientos y tu asistencia siguen igual (migración v6).
    2. En **Hoy**, el botón de la báscula se llama ahora **Cuerpo** y abre la pestaña **Peso**, que funciona como antes. Cambia a **Medidas** tocándola y deslizando: el botón pasa a **Añadir medidas** y el menú ⋮ desaparece. Sale «Aún no has registrado medidas…».
    3. **Añadir medidas**: escribe 3 zonas, pasando de un campo al siguiente con la tecla «siguiente» y con coma decimal, y **Guardar**. Añade otra sesión de un día pasado. Escribe `400` en una zona: sale el error junto a ese campo y no guarda.
    4. Añade otra sesión el mismo día con una zona ya medida y otra nueva: pide sustituir solo la primera, nombrándola.
    5. Toca una zona: su gráfica (cambia el periodo y toca un punto) y su historial. Edita una medida y borra otra. Borra la última medida de una zona: se cierra el detalle y la zona desaparece.
    6. Cambia a **in** en Ajustes: todo se ve en pulgadas y el error dice «Entre 2 y 118,1 in».
    7. Vistazo en **Português** y **English**: nombres de las zonas, textos y formato de números y fechas.

    Por qué: la migración con tus datos reales, las pestañas, el formulario de 11 campos con el teclado del móvil y la gráfica son lo que los tests no pueden ver.
