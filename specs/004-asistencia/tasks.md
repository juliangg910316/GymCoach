# Tareas — Spec 004: Asistencia
Estado: aprobada

Spec: `spec.md` (aprobada) · Plan: `plan.md` (aprobado). Cada tarea empieza con sus tests en rojo y termina con `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.

## Bloque A — Pantalla de asistencia completa

- [x] **T1. Dominio: estado de un día y adherencia.** RF-4, RF-7–RF-10
  - Crear `domain/asistencia.dart` con `EstadoDia`, `estadoDia`, `Adherencia` (con `porcentaje`), `adherencia`, `ResumenMes` + `resumenMes` y `ultimas4Semanas` (plan §4.1–§4.2).
  - Tests: `test/domain/asistencia_test.dart` con el ejemplo de la spec (rutina L-X-V desde el 2026-01-05, hoy jueves 22): estados del mes (entrenado, falta el 14, extra el 17, previsto el 23, ninguno en los descansos, extra el 3 antes del inicio); 7 de 8 → 88; pendiente si hoy fuera el miércoles 21 → 6 de 7 → 86; sin rutina → extra y sin adherencia; rutina sin empezar; mensual con semana de descarga; últimas 4 semanas cruzando de diciembre a enero; mes sin previstos → `porcentaje == null`.
  - Hecho cuando: esos tests pasan junto con todos los anteriores.

- [x] **T2. Dominio: racha y cuadrícula del mes; formatos de mes y días.** RF-3, RF-6, RF-12
  - `racha` (plan §4.3), `semanasDelMes`, `primeroDeMes`, `sumarMeses`, `puedeAvanzarMes` en `domain/asistencia.dart`; `formatearMes` e `inicialesDias` en `utils/formatters.dart`.
  - Tests: `asistencia_test.dart` (amplía): racha 0 / 2 / 3 del ejemplo, falta en la semana en curso → 0, semana sin previstos en medio, no cuenta antes del inicio, sin rutina → 0; enero de 2026 (empieza en jueves, 5 filas) y febrero de 2027 (4 filas); `sumarMeses` cruzando de año; `puedeAvanzarMes`. `formatters_test.dart`: "enero de 2026" / "janeiro de 2026" / "January 2026" e iniciales `L M X J V S D` / `S T Q Q S S D` / `M T W T F S S`.
  - Hecho cuando: esos tests pasan.

- [x] **T3. Repositorio: días entrenados.** RF-4
  - `EntrenamientoRepository.diasEntrenados({required DateTime hasta})` en el contrato, en drift (plan §4.5) y en el fake (con `esDiaEntrenado`).
  - Tests: `entrenamiento_repository_drift_test.dart` (amplía): días con alguna serie hecha hasta `hasta`; excluye guardados sin series hechas, vacíos y posteriores; sin datos → vacío; error → `Result.error`.
  - Hecho cuando: esos tests pasan.

- [x] **T4. Cubit de la asistencia.** RF-3, RF-6–RF-14
  - `ui/asistencia/view_model/asistencia_state.dart` + `asistencia_cubit.dart` (plan §4.4): `cargar(mes)`, `mesAnterior`, `mesSiguiente` (sin volver a leer), `sinDatos`, reloj inyectado; `registerFactory<AsistenciaCubit>`.
  - Tests: `asistencia_cubit_test.dart` (reloj fijo): carga del mes con el resumen, las 4 semanas y la racha del ejemplo; cambiar de mes con tope en el de hoy y sin nuevas lecturas; sin datos; error de rutina o de días; recargar tras cambiar la rutina del fake recalcula las faltas.
  - Hecho cuando: esos tests pasan.

- [x] **T5. Pantalla de asistencia, ruta y botón en Hoy.** RF-1–RF-9, RF-12–RF-14
  - `AsistenciaScreen` (cabecera del mes, `CalendarioMes`, leyenda y resumen), `ui/core/ui/estado_dia_visual.dart`, estados vacío y de error; `RouteNames.asistencia` + `MaterialPageRoute<DateTime>` en `AppRouter`; botón **Asistencia** en `_BarraDia` (abre en el mes del día mostrado y aplica `irA` al volver con un día); textos en los tres ARB.
  - Tests: `asistencia_screen_test.dart` (es y en, plan §9) y `entrenamiento_screen_test.dart` (amplía: abrir con el día mostrado, volver con una fecha o sin ella).
  - Hecho cuando: los tests pasan y `flutter build apk --debug` compila.
  - ⏸ **Punto de control (autor):** instala encima (`flutter run --dart-define-from-file=env.json`).
    1. En **Hoy** aparece el botón de calendario y la fecha de la cabecera se sigue leyendo. Tócalo: se abre **Asistencia** en el mes del día que estabas viendo.
    2. Con tus datos reales, las marcas del mes coinciden con lo que entrenaste y con tu rutina (entrenado, falta, extra, pendiente hoy si aún no entrenaste, previsto en los días futuros), con iconos distintos y hoy resaltado; la leyenda los explica.
    3. El resumen del mes ("Este mes: … % · … de … días", faltas y extras), las últimas 4 semanas y la racha cuadran con lo que ves.
    4. Ve a meses anteriores (incluido uno antes de tu rutina: solo extras y "sin días previstos"); el botón de mes siguiente está desactivado en el mes actual. Todo aparece al momento.
    5. Toca un día pasado: vuelves a **Hoy** con ese día. Vuelve a abrir la asistencia y sal con atrás: Hoy no cambia de día.
    6. En **Rutina**, quita un día de entrenamiento (o cámbialo) y vuelve a la asistencia: las faltas de ese día de la semana desaparecen y, si lo entrenaste, sale como extra. Deshaz el cambio.
    7. Repite un vistazo en **Português** y **English**: nombre del mes, iniciales de los días, leyenda y resumen.

    Por qué: es el aspecto del calendario en el móvil y la comprobación con tus datos reales, que los tests no pueden ver.
