# Spec 004 — Asistencia
Estado: implementada

## Contexto y objetivo

Con la rutina (spec 002) y los entrenamientos registrados (spec 003), la app ya sabe qué estaba previsto cada día y qué se entrenó. Falta **verlo de un vistazo**: qué días fui, cuáles falté, cuándo entrené de más y si soy constante. La constancia es uno de los objetivos de la app (`docs/ESPECIFICACION.md`) y uno de los datos que el coach de IA usará después (spec 008).

Esta spec añade una pantalla de **asistencia**: un calendario mensual con cada día marcado (entrenado, falta, extra o pendiente), la **adherencia** del mes y de las últimas 4 semanas, y la **racha** de semanas completas.

Lo previsto se calcula con la rutina actual y no se guarda (decisión D-1 del plan de la spec 003). Por eso las faltas solo cuentan desde la fecha de inicio de la rutina actual, y editar la rutina las recalcula (decisión del autor).

## Usuarios

- El autor, único usuario de la app, revisando en casa o en el gimnasio si está siendo constante.

## Historias de usuario

- HU-1. Como usuario, quiero ver en un calendario qué días entrené y qué días falté para saber si estoy siendo constante.
- HU-2. Como usuario, quiero ver mi adherencia del mes en un porcentaje para comparar unos meses con otros.
- HU-3. Como usuario, quiero ver cuántas semanas seguidas he cumplido todo lo previsto para motivarme a no romper la racha.
- HU-4. Como usuario, quiero tocar un día del calendario e ir a su entrenamiento para revisarlo o completarlo.

## Definiciones

- **Hoy**: la fecha local del móvil (nunca UTC), como en las specs 002 y 003.
- **Día previsto**: un día con algo previsto en la rutina actual (definición de lo previsto de la spec 003). No hay días previstos sin rutina, antes de la fecha de inicio de la rutina ni en los días de descanso.
- **Día entrenado**: un día con al menos una serie hecha (spec 003).
- **Falta**: un día previsto, **anterior a hoy**, que no es entrenado.
- **Pendiente**: hoy, si es un día previsto y aún no es entrenado. No es falta.
- **Día extra**: un día entrenado que no es previsto (día de descanso, sin rutina o antes del inicio de la rutina).
- **Adherencia de un periodo**: días previstos entrenados ÷ días previstos del periodo, contando solo los días hasta hoy y sin contar hoy si está pendiente. Se muestra como porcentaje entero redondeado (87,5 % → 88 %). Los días extra no cuentan. Si el periodo no tiene ningún día previsto contable, no hay adherencia.
- **Últimas 4 semanas**: los 28 días que terminan hoy (hoy incluido).
- **Semana**: de lunes a domingo, como en la spec 002.
- **Semana cumplida**: una semana con al menos un día previsto y todos sus días previstos entrenados.
- **Racha**: número de semanas cumplidas seguidas, contando hacia atrás desde la última semana terminada. La semana en curso se suma cuando ya está cumplida; mientras no tenga faltas, no rompe la racha. Las semanas sin días previstos ni suman ni rompen la racha, y la racha no se cuenta antes de la fecha de inicio de la rutina actual.

## Requisitos funcionales

### Abrir la asistencia
- RF-1: EL SISTEMA añade en la barra de la pestaña Hoy un botón **Asistencia** (icono de calendario) que abre la pantalla de asistencia en el mes del día que se está mostrando en Hoy.
- RF-2: CUANDO el usuario toca un día del calendario que sea hoy o anterior, EL SISTEMA vuelve a la pestaña Hoy y muestra ese día. Los días futuros no se pueden tocar.

### Calendario
- RF-3: EL SISTEMA muestra el mes con su nombre y año en el formato del idioma activo (`enero de 2026` / `janeiro de 2026` / `January 2026`), en una cuadrícula de semanas de lunes a domingo con las iniciales de los días en el idioma activo.
- RF-4: EL SISTEMA marca cada día del mes según su estado: **entrenado** (previsto y entrenado), **extra**, **falta**, **pendiente** o **previsto** (un día previsto futuro). Los días sin nada previsto ni entrenado no llevan marca. Cada estado se distingue por un icono además del color, y hoy se resalta.
- RF-5: EL SISTEMA muestra bajo el calendario una leyenda con los estados y sus marcas.
- RF-6: CUANDO el usuario toca **mes anterior** o **mes siguiente**, EL SISTEMA muestra ese mes. **Mes siguiente** está desactivado en el mes de hoy.

### Adherencia y resumen
- RF-7: EL SISTEMA muestra la adherencia del mes que se está viendo como porcentaje y en días: **"88 % · 7 de 8 días"**, junto con el número de faltas y de días extra del mes (**"1 falta · 1 extra"**).
- RF-8: EL SISTEMA muestra la adherencia de las **últimas 4 semanas**, que no cambia al cambiar de mes.
- RF-9: SI un periodo no tiene ningún día previsto contable, ENTONCES EL SISTEMA muestra **"Sin días previstos"** en lugar del porcentaje.
- RF-10: EL SISTEMA calcula las faltas, los días previstos y la adherencia con la rutina actual y solo desde su fecha de inicio. Antes de esa fecha solo se marcan los días entrenados, como extra.
- RF-11: CUANDO cambia la rutina (se edita, se sustituye o se borra), EL SISTEMA recalcula la próxima vez que se abra la asistencia los días previstos, las faltas, la adherencia y la racha de todos los días, sin modificar ningún entrenamiento.

### Racha
- RF-12: EL SISTEMA muestra la racha actual en semanas: **"Racha: 3 semanas"** (plural según el idioma), o **"Sin racha"** si es 0.

### Estados vacíos y errores
- RF-13: MIENTRAS no haya rutina ni ningún día entrenado, EL SISTEMA muestra un mensaje que explica que la asistencia aparecerá al crear una rutina o registrar un entrenamiento (RC-2).
- RF-14: SI falla la carga de la asistencia, ENTONCES EL SISTEMA muestra un error comprensible con **Reintentar**.

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión.
- RNF-2: Las reglas de esta spec (estado de un día, faltas, extras, pendiente, adherencia de un periodo, últimas 4 semanas, semana cumplida y racha) tienen tests automáticos con los ejemplos de esta spec, con "hoy" fijado en el test.
- RNF-3: Abrir la asistencia o cambiar de mes con 2 años de entrenamientos registrados (unos 400 días) muestra el mes en menos de 1 segundo en un móvil de gama media.
- RNF-4: No se añaden ni modifican datos guardados: la asistencia se calcula a partir de la rutina y los entrenamientos.

## Ejemplos (para los tests)

Rutina **semanal** con lunes, miércoles y viernes de entrenamiento, que empieza el **lunes 5 de enero de 2026**. Hoy es el **jueves 22 de enero de 2026**.

- Días previstos hasta hoy en enero: 5, 7, 9, 12, 14, 16, 19 y 21 → 8 días (el jueves 22 no es previsto).
- Entrenados todos menos el miércoles 14, y además el sábado 17 → **7 de 8 = 88 %**, **1 falta** (14), **1 extra** (17).
- El viernes 23 y el resto de lunes, miércoles y viernes de enero se marcan como **previsto**.
- Racha: la semana del 5 al 11 está cumplida; la del 12 al 18 tiene una falta; la del 19 al 25 está en curso sin faltas, pero aún no cumplida (falta el viernes 23) → **Sin racha**. Si el 14 también se hubiera entrenado → **Racha: 2 semanas**, y al entrenar el viernes 23 → **3 semanas**.
- Un entrenamiento del sábado 3 de enero (antes del inicio de la rutina) se marca como **extra** y no cuenta en la adherencia.
- Hoy, si fuera miércoles 21 y aún sin series hechas: **pendiente**, no falta; la adherencia del mes sería 6 de 7 días (86 %).

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Botón y título | Asistencia | Frequência | Attendance |
| Estados (leyenda) | Entrenado / Extra / Falta / Pendiente / Previsto | Treinado / Extra / Falta / Pendente / Previsto | Done / Extra / Missed / Pending / Planned |
| Adherencia del mes | Este mes: {porcentaje} % · {entrenados} de {previstos} días | Este mês: {porcentaje} % · {entrenados} de {previstos} dias | This month: {porcentaje}% · {entrenados} of {previstos} days |
| Faltas y extras | {faltas, plural, =1{1 falta} other{{faltas} faltas}} · {extras, plural, =1{1 extra} other{{extras} extra}} | {faltas, plural, =1{1 falta} other{{faltas} faltas}} · {extras, plural, =1{1 extra} other{{extras} extras}} | {faltas, plural, =1{1 missed} other{{faltas} missed}} · {extras, plural, =1{1 extra} other{{extras} extra}} |
| Últimas 4 semanas | Últimas 4 semanas: {porcentaje} % | Últimas 4 semanas: {porcentaje} % | Last 4 weeks: {porcentaje}% |
| Sin previstos | Sin días previstos | Sem dias previstos | No planned days |
| Racha | Racha: {n, plural, =1{1 semana} other{{n} semanas}} / Sin racha | Sequência: {n, plural, =1{1 semana} other{{n} semanas}} / Sem sequência | Streak: {n, plural, =1{1 week} other{{n} weeks}} / No streak |
| Navegación | Mes anterior / Mes siguiente | Mês anterior / Próximo mês | Previous month / Next month |
| Vacío | Aquí verás tu asistencia cuando crees una rutina o registres un entrenamiento. | Aqui você verá sua frequência quando criar uma rotina ou registrar um treino. | Your attendance will show here once you create a routine or log a workout. |

El nombre del mes, las iniciales de los días y los números siguen el formato del idioma activo. El error de carga reutiliza los textos existentes ("No se pudo cargar…" y **Reintentar**).

## Navegación

- **Hoy** → botón **Asistencia** en la barra → pantalla de asistencia (por encima de la barra inferior), en el mes del día mostrado.
- En la pantalla de asistencia:
  - **Mes anterior** / **Mes siguiente** (desactivado en el mes de hoy).
  - Tocar un día (hoy o anterior) → vuelve a **Hoy** mostrando ese día.
  - Volver (flecha o botón atrás del sistema) → vuelve a **Hoy** sin cambiar el día mostrado.
- Las demás pestañas no cambian.

## Casos límite

- **Sin rutina, con entrenamientos**: todos los días entrenados son extra; no hay faltas; la adherencia es "Sin días previstos" y la racha "Sin racha".
- **Rutina que aún no ha empezado** (inicio el lunes siguiente): los días previstos futuros se marcan como previsto; hasta entonces no hay faltas.
- **Sustituir la rutina por otra con fecha de inicio posterior**: las faltas anteriores a la nueva fecha desaparecen y esos días entrenados pasan a ser extra (decisión del autor; el historial de entrenamientos no cambia).
- **Editar un día de la rutina** (p. ej., quitar el miércoles): los miércoles pasados dejan de ser falta o previsto y, si se entrenaron, pasan a extra.
- **Rutina mensual**: cada fecha usa su semana del ciclo, así que la semana 4 de descarga puede tener menos días previstos.
- **Entrenamiento guardado sin series hechas** en un día previsto pasado: es falta. En un día no previsto: sin marca.
- **Mes con todos los días futuros** (el mes de hoy recién empezado): se muestran los previstos; la adherencia del mes es "Sin días previstos" si aún no hay ninguno contable.
- **Mes anterior al inicio de la rutina**: solo días extra; "Sin días previstos".
- **Cambio de mes y de año**: el calendario y las últimas 4 semanas cruzan meses y años sin saltos (p. ej., del 29 de diciembre al 25 de enero).
- **Cambio de hora (horario de verano)**: no altera los días, que son fechas locales sin hora.
- **Semana que empieza en un mes y termina en otro**: para la racha cuenta entera, aunque el calendario la muestre partida.
- **Semana del inicio de la rutina empezada a mitad de semana**: no ocurre, porque la rutina siempre empieza en lunes (spec 002).

## Fuera de alcance

- Congelar lo previsto de cada día para que editar la rutina no cambie las faltas pasadas (decisión del autor: se recalculan).
- Justificar una falta (enfermedad, viaje…) o marcar un día como "no fui" con una nota.
- Que un día extra compense una falta.
- Vista semanal o anual, gráficos de adherencia y mejor racha histórica.
- Racha de días.
- Recordatorios y notificaciones (v2).
- El resumen de asistencia para el coach de IA (spec 008).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales, que se comprueban en el recorrido manual.
- Las reglas de dominio cubren los ejemplos de esta spec (adherencia 7 de 8 = 88 %, falta, extra, pendiente, racha 0/2/3, cambio de mes y de año), con "hoy" fijado.
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual del autor en Android o iOS, con sus datos reales, en es, pt y en:
  - abrir la asistencia desde Hoy y comprobar las marcas del mes y la adherencia;
  - ir a un mes anterior;
  - tocar un día y llegar a su entrenamiento;
  - editar la rutina y ver cómo cambian las faltas.

## Dudas abiertas

- Ninguna. El autor debe revisar los textos de la interfaz (sobre todo "Frequência" y "Sequência" en pt) y la definición de racha antes de aprobar.
