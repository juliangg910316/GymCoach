# Tareas — Spec 007: Progreso por ejercicio
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado el 2026-12-08, con D-5: distintivo como icono 🏆 y «Récord» en el tooltip y la semántica).

Cada tarea empieza con sus tests en rojo y termina con:
- `dart format .` sin cambios;
- `flutter analyze` sin avisos;
- `flutter test` en verde, incluidos todos los tests de las specs 001–006.

No hay cambios en drift (`schemaVersion` sigue en 6) ni en Supabase.

## Bloque A — Progreso por ejercicio completo

- [x] **T1. Dominio: sesiones, 1RM, volumen, peso corporal y récords.** RF-6, RF-7, RF-10, RNF-2
  - Crea `domain/models/sesion_ejercicio.dart` y `domain/progreso.dart`, con:
    - `unoRm`, `volumen`, `repsDeSesion` y `esDePesoCorporal`;
    - `RecordSerie`, `RecordSesion` y `sealed Records`;
    - `calcularRecords` (plan §3).
  - Tests: `test/domain/progreso_test.dart`, con los ejemplos de Press de banca y Dominadas:
    - 1RM 76 · 70,9 · 80 · 11,7, y volumen 1362,5 · 855 · 795, sin contar la serie sin hacer;
    - los récords del ejemplo, y Dominadas con y sin lastre;
    - el empate de 1RM del 8 ene, y 65 × 5 supera a 65 × 3;
    - sin sesiones, `null`.
  - Hecho cuando: esos tests pasan.

- [x] **T2. Dominio: gráfica, historial y series con récord.** RF-8, RF-11, RF-14–RF-16, RNF-2, RNF-4
  - En `progreso.dart`: `puntosDeProgreso`, `historialDeProgreso`, `conDiaMostrado` y `seriesConRecord` (plan §3).
  - Tests: en `progreso_test.dart`:
    - puntos 60 · 62,5 · 65, y en Dominadas 8 · 10 · 9;
    - historial de la más reciente a la más antigua;
    - `conDiaMostrado`: sustituye el día, lo añade si es nuevo y lo quita si se queda sin series hechas;
    - `seriesConRecord`:
      - el 22 ene, {(0,0), (0,1)}, y el 15 ene, ninguna;
      - al desmarcar 65 × 3, el 15 ene pasa a tener (0,0);
      - con el mismo ejercicio dos veces en un día, y con una serie sin hacer intercalada, las posiciones salen bien;
    - rendimiento: unas 15.000 series sintéticas en bastante menos de 1 s.
  - Hecho cuando: esos tests pasan.

- [x] **T3. Repositorio: `sesiones(ids)`.** RF-10, RF-14, RNF-4
  - `EntrenamientoRepository.sesiones` y su implementación en drift: una consulta con `JOIN` e `IN`, solo las series hechas, agrupadas y ordenadas (plan §4.1).
  - `FakeEntrenamientoRepository.sesiones`, calculado a partir de lo que tiene guardado, con un interruptor para fallar.
  - Tests: en `entrenamiento_repository_drift_test.dart` (BD en memoria):
    - agrupa y ordena;
    - ignora las series sin hacer;
    - une el mismo ejercicio repetido en un día;
    - devuelve varios ids a la vez y omite los que no tienen sesiones;
    - incluye un ejercicio archivado;
    - con una lista vacía devuelve un mapa vacío;
    - con `DROP TABLE series`, `Result.error`.
  - Hecho cuando: esos tests pasan.

- [x] **T4. Cubit del progreso.** RF-5–RF-12, RF-17, RF-18
  - `ui/progreso/view_model/`: `ProgresoState`, con los getters `records`, `delPeriodo`, `puntos` (en la unidad), `esDePesoCorporal` e `historial`, y `ProgresoCubit`, con `cargar(ejercicio)` y `cambiarPeriodo` (plan §5.1).
  - Reloj inyectado y `registerFactory<ProgresoCubit>`.
  - Tests: `test/ui/progreso/view_model/progreso_cubit_test.dart`, con el reloj fijo en el 22 ene de 2026 y fakes:
    - `listo` con los records, los puntos y el historial del ejemplo;
    - puntos en lb;
    - `cambiarPeriodo`;
    - si falla, `error`, y al recargar se recupera.
  - Hecho cuando: esos tests pasan.

- [x] **T5. Pantalla de progreso y ruta.** RF-4–RF-13, RF-17, RF-18
  - `ProgresoScreen`:
    - título con `nombreEjercicio`;
    - `_Records`;
    - `_Grafica`, con `SelectorPeriodo` y `GraficaSerie`, o el mensaje de RF-9;
    - `_Historial`, sin acciones;
    - vacío y error con **Reintentar**.
  - `lineaSeries` pasa a `textos_dominio.dart` (D-6) y la usan la última vez y el historial.
  - `RouteNames.progreso = '/progreso'` en `AppRouter`, con `ProgresoCubit..cargar(ejercicio)`.
  - ARB: las claves `progreso*` del plan §6.
  - Tests: `test/ui/progreso/widgets/progreso_screen_test.dart`:
    - título en es y en en;
    - récords en kg;
    - en lb, «143,3 lb × 3», «176,4 lb · 132,3 lb × 10» y «3003,8 lb»;
    - Dominadas, «10 reps · 15 ene» y «18 reps · 22 ene»;
    - `LineChart` con 3 sesiones y el mensaje con 1;
    - el orden del historial;
    - vacío;
    - error con **Reintentar**;
    - textos en pt.

    Los tests de la última vez de la 003 siguen pasando sin cambios.
  - Hecho cuando: esos tests pasan.

- [x] **T6. Hoy: acceso al progreso y distintivo de récord.** RF-1–RF-3, RF-14–RF-16, RF-19
  - `TarjetaEjercicio`: nombre tocable (al menos 48 dp), **Ver progreso** en el menú y `esRecord`.
  - `FilaSerie.record`: icono 🏆 en el hueco de la derecha de la serie hecha, con tooltip y semántica «Récord» (D-5).
  - `EntrenamientoState.historialRecords` y el getter `seriesConRecord`.
  - `EntrenamientoCubit`: carga las `sesiones` de los ejercicios del día y del que se añade; si falla, mapa vacío.
  - `EntrenamientoScreen`: `pushNamed(RouteNames.progreso, …)`, sin recargar al volver.
  - ARB: `hoyVerProgreso`.
  - Tests: en los tests del Cubit y de la pantalla de Hoy:
    - tocar el nombre y **Ver progreso** abren `/progreso` con el ejercicio (ruta de prueba), y al volver sigue el mismo día;
    - el icono «Récord» aparece en las series del ejemplo;
    - desmarcar lo quita, y superar el récord con otra serie lo mueve a esa serie;
    - si `sesiones` falla, no hay distintivos y se sigue marcando.

    Todos los tests de la 003 y la 004 siguen pasando.
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala **encima** de la versión actual (`flutter run --dart-define-from-file=env.json`).
    1. En **Hoy**, toca el nombre de un ejercicio que ya hayas entrenado: se abre su progreso con el nombre como título. Vuelve: Hoy sigue en el mismo día. Repite desde el menú ⋮ con **Ver progreso**.
    2. Comprueba que los récords (peso máximo, 1RM y mayor volumen) coinciden con tus datos. Cambia el periodo de la gráfica y toca un punto. Revisa el historial.
    3. Abre un ejercicio sin series hechas: sale «Aún no hay series hechas…».
    4. Marca una serie que bata tu récord: aparece 🏆 en esa serie, y al mantener pulsado se ve «Récord». Desmárcala: desaparece. Ve a un día pasado con un récord ya superado: no lleva 🏆.
    5. Un ejercicio de peso corporal (dominadas o fondos sin lastre): récords y gráfica en repeticiones.
    6. Cambia a **lb** en Ajustes y echa un vistazo en **Português** y **English**.
    7. Comprueba que la pantalla de progreso y los distintivos aparecen al momento con tu historial real.

    Por qué: el aspecto de la gráfica y del icono (D-5), la zona táctil del nombre y la velocidad con datos reales son lo que los tests no pueden ver.
