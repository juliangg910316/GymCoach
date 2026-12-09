# Spec 007 — Progreso por ejercicio
Estado: implementada

## Contexto y objetivo

Con los entrenamientos registrados (spec 003) ya hay datos para responder a la pregunta que motiva la app: **¿estoy progresando?** (`docs/ESPECIFICACION.md`, problema y objetivos). Hoy solo se ve «la última vez» de cada ejercicio, que no dice si el peso sube semana a semana ni cuál es la mejor marca.

Esta spec añade el **progreso de cada ejercicio**:
- sus **récords**;
- una **gráfica** de su evolución por sesión;
- el **historial** de sus sesiones.

Se consulta desde el propio ejercicio en la pestaña **Hoy**, donde se decide si subir el peso. Además, Hoy marca con **Récord** la serie que tiene el récord vigente de su ejercicio. Los récords también serán datos para el coach de IA (spec 008).

## Usuarios

- El autor, único usuario de la app, en el gimnasio entre series o en casa revisando cómo va.

## Historias de usuario

- HU-1. Como usuario, quiero ver los récords de un ejercicio para saber cuál es mi mejor marca.
- HU-2. Como usuario, quiero ver en una gráfica cómo evoluciona el peso de un ejercicio para saber si progreso o estoy estancado.
- HU-3. Como usuario, quiero ver el historial de sesiones de un ejercicio para comparar lo que hice en cada una.
- HU-4. Como usuario, quiero que Hoy me marque la serie que es récord para saber en el momento que he superado mi marca.
- HU-5. Como usuario que hace dominadas o fondos sin lastre, quiero ver mi progreso en repeticiones, porque el peso siempre es 0.

## Definiciones

- **Hoy**: la fecha local del móvil (nunca UTC), como en las specs anteriores.
- **Serie hecha**: una serie marcada como hecha (spec 003). Las series sin hacer no cuentan para nada de esta spec.
- **Sesión de un ejercicio**: un día con al menos una serie hecha de ese ejercicio del catálogo. Si el ejercicio aparece dos veces ese día, es una sola sesión que reúne las series hechas de ambos, en el orden del día (como «la última vez» en la spec 003).
- **Ejercicio de peso corporal**: un ejercicio cuyas series hechas tienen **todas** peso 0. Si alguna tiene peso mayor que 0 (lastre), deja de serlo y pasa a medirse con peso.
- **1RM estimado** de una serie: `peso × (1 + repeticiones / 30)` (fórmula de Epley), calculado en kg.
- **Volumen de una sesión**: la suma de `peso × repeticiones` de sus series hechas.
- **Récords de un ejercicio con peso** (el que no es de peso corporal):
  - **Peso máximo**: la serie hecha con más peso. Con el mismo peso, gana la de más repeticiones.
  - **Mejor 1RM estimado**: la serie hecha con el mayor 1RM estimado.
  - **Mayor volumen**: la sesión con más volumen.
- **Récords de un ejercicio de peso corporal**:
  - **Máximo de repeticiones**: la serie hecha con más repeticiones.
  - **Más repeticiones en una sesión**: la sesión con más repeticiones sumadas.
- **Empates**: si dos series o sesiones empatan en un récord, lo tiene la más antigua (la de la fecha anterior y, en el mismo día, la que va antes). Para quitarle un récord a otra, hay que superarlo estrictamente.
- **Récord vigente**: el que tiene una serie o sesión teniendo en cuenta **todas** las sesiones registradas, también las posteriores al día que se está mirando.
- **Periodo de la gráfica**: 30 días, 90 días o Todo, como en las specs 005 y 006.

## Requisitos funcionales

### Acceso desde Hoy
- RF-1: EL SISTEMA añade a cada ejercicio de la pestaña **Hoy** la opción **Ver progreso** en su menú, y abre el progreso de ese ejercicio también al tocar su nombre.
- RF-2: CUANDO el usuario elige **Ver progreso** o toca el nombre de un ejercicio, EL SISTEMA abre la pantalla de **progreso** de ese ejercicio del catálogo, sea predefinido, propio o archivado.
- RF-3: CUANDO el usuario vuelve desde el progreso, EL SISTEMA muestra **Hoy** con el mismo día que se estaba mostrando.

### Pantalla de progreso
- RF-4: EL SISTEMA muestra como título de la pantalla de progreso el nombre del ejercicio, en el idioma activo si es predefinido.
- RF-5: EL SISTEMA muestra en la pantalla de progreso, de arriba abajo:
  - los récords del ejercicio (RF-6 y RF-7);
  - la gráfica (RF-8 a RF-10);
  - el historial de sesiones (RF-11).
- RF-6: MIENTRAS el ejercicio sea de peso, EL SISTEMA muestra tres récords, cada uno con su fecha:
  - **Peso máximo**: el peso y sus repeticiones (**"65 kg × 3 · 22 ene"**);
  - **Mejor 1RM estimado**: el 1RM y la serie de la que sale (**"80 kg · 60 kg × 10 · 22 ene"**);
  - **Mayor volumen**: el volumen de la sesión (**"1362,5 kg · 8 ene"**).
- RF-7: MIENTRAS el ejercicio sea de peso corporal, EL SISTEMA muestra dos récords, cada uno con su fecha:
  - **Máximo de repeticiones** (**"10 reps · 15 ene"**);
  - **Más repeticiones en una sesión** (**"18 reps · 22 ene"**).
- RF-8: EL SISTEMA muestra una gráfica de línea con un punto por sesión del periodo elegido, con el selector de periodo (**30 días**, **90 días** por defecto, o **Todo**), como las de las specs 005 y 006:
  - las fechas reales en el eje horizontal;
  - el **peso máximo de la sesión** en la unidad elegida en el eje vertical; en un ejercicio de peso corporal, el **máximo de repeticiones de la sesión**;
  - la fecha y el valor al tocar un punto.
- RF-9: SI el periodo elegido tiene menos de 2 sesiones, ENTONCES EL SISTEMA muestra en lugar de la gráfica **"Entrena este ejercicio al menos 2 días en este periodo para ver la gráfica."**
- RF-10: EL SISTEMA calcula la gráfica, los récords y el historial con todas las sesiones registradas, sin importar desde qué día de Hoy se abrió el progreso.
- RF-11: EL SISTEMA muestra bajo la gráfica el historial de sesiones, de la más reciente a la más antigua. Cada sesión lleva su fecha y sus series hechas en orden, con el formato de «la última vez» de la spec 003 (**"22 ene: 65 kg × 3 · 60 kg × 10"**; las de peso 0, solo `× 12`).
- RF-12: MIENTRAS el ejercicio no tenga ninguna sesión, EL SISTEMA muestra en la pantalla de progreso, en lugar de los récords, la gráfica y el historial, **"Aún no hay series hechas de este ejercicio. Márcalas como hechas en Hoy para ver tu progreso."** (RC-2).
- RF-13: La pantalla de progreso es solo de consulta: no permite editar ni borrar series ni sesiones (se hace en **Hoy**, spec 003).

### Récord en Hoy
- RF-14: MIENTRAS una serie hecha que se ve en **Hoy** tenga un récord vigente de su ejercicio, EL SISTEMA la marca con el distintivo 🏆 **Récord**. Cuentan estos récords:
  - en un ejercicio de peso, **Peso máximo** o **Mejor 1RM estimado**;
  - en uno de peso corporal, **Máximo de repeticiones**.

  Los récords de sesión (**Mayor volumen** y **Más repeticiones en una sesión**) no se marcan en Hoy.
- RF-15: CUANDO el usuario marca o desmarca una serie, o cambia su peso o sus repeticiones, EL SISTEMA recalcula los récords del ejercicio y actualiza el distintivo de las series que se ven:
  - una serie que pasa a tener un récord lo muestra;
  - una que lo pierde, por desmarcarse o porque otra serie lo supera, deja de mostrarlo.
- RF-16: EL SISTEMA aplica RF-14 y RF-15 en cualquier día que se muestre en Hoy. Una serie de un día pasado solo lleva el distintivo si sigue teniendo el récord vigente.

### Unidades
- RF-17: EL SISTEMA muestra los pesos, el 1RM estimado, el volumen y la gráfica en la unidad de peso elegida en Ajustes (kg o lb), con 1 decimal como máximo y sin separador de miles, como el resto de la app (RC-4). Los cálculos se hacen con los valores guardados en kg, y el resultado se convierte al mostrarlo.

### Errores
- RF-18: SI falla la carga del progreso, ENTONCES EL SISTEMA muestra un error comprensible con **Reintentar**.
- RF-19: SI fallan los récords al cargar Hoy, ENTONCES EL SISTEMA muestra el entrenamiento igualmente, sin distintivos, y no bloquea el registro de series.

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión.
- RNF-2: Las reglas de esta spec tienen tests automáticos con los ejemplos de esta spec:
  - sesiones de un ejercicio;
  - ejercicio de peso corporal o con peso;
  - 1RM estimado y volumen;
  - cada récord y sus empates;
  - las series con récord vigente;
  - los puntos de la gráfica y las sesiones del periodo, con "hoy" fijado en el test.
- RNF-3: Abrir el progreso de un ejercicio desde Hoy cuesta 1 toque (su nombre).
- RNF-4: Con 3 años de entrenamientos (4 días por semana, 6 ejercicios por día y 4 series por ejercicio: unas 15.000 series), la pantalla de progreso y los distintivos de Hoy se muestran en menos de 1 segundo en un móvil de gama media.
- RNF-5: Esta spec no cambia los datos guardados: todo se calcula a partir de los entrenamientos de la spec 003.

## Ejemplos (para los tests)

Hoy es el **jueves 22 de enero de 2026**.

**Press de banca** (series hechas, en kg):
- **8 ene:** 60 × 8 · 60 × 8 · 57,5 × 7.
- **15 ene:** 62,5 × 6 · 60 × 8, y una serie de 65 × 5 sin hacer.
- **22 ene:** 65 × 3 · 60 × 10.

Cálculos:
- **1RM estimado:**
  - 8 ene: 76 · 76 · 70,9;
  - 15 ene: 75 · 76;
  - 22 ene: 71,5 · 80.
- **Volumen:** 8 ene **1362,5**; 15 ene **855**; 22 ene **795**. La serie sin hacer de 65 × 5 no cuenta.

Resultados:
- **Récords:**
  - **Peso máximo**: "65 kg × 3 · 22 ene";
  - **Mejor 1RM estimado**: "80 kg · 60 kg × 10 · 22 ene";
  - **Mayor volumen**: "1362,5 kg · 8 ene".
- **Gráfica en 90 días:** 3 puntos (60, 62,5 y 65).
- **Historial:**
  1. 22 ene: 65 kg × 3 · 60 kg × 10.
  2. 15 ene: 62,5 kg × 6 · 60 kg × 8.
  3. 8 ene: 60 kg × 8 · 60 kg × 8 · 57,5 kg × 7.
- **Distintivo en Hoy:**
  - el 22 ene, en 65 × 3 (peso máximo) y en 60 × 10 (1RM);
  - el 15 ene y el 8 ene, en ninguna serie, porque sus récords los ha superado el 22 ene;
  - antes de que existiera el 22 ene, el empate de 1RM (76) entre el 8 ene y el 15 ene lo tenía la **primera serie del 8 ene**.
- **Al desmarcar 65 × 3 del 22 ene:**
  - el peso máximo vuelve a la serie 62,5 × 6 del 15 ene, que muestra 🏆 **Récord** al ir a ese día;
  - el 1RM sigue siendo de 60 × 10 del 22 ene.
- **En lb:**
  - peso máximo "143,3 lb × 3";
  - 1RM "176,4 lb · 132,3 lb × 10";
  - volumen "3003,8 lb".

**Dominadas** (peso 0 en todas las series hechas):
- **8 ene:** × 8 · × 7.
- **15 ene:** × 10 · × 6.
- **22 ene:** × 9 · × 9.

Resultados:
- Es de peso corporal.
- **Récords:** **Máximo de repeticiones** "10 reps · 15 ene"; **Más repeticiones en una sesión** "18 reps · 22 ene" (el 8 ene suma 15 y el 15 ene, 16).
- **Gráfica:** 8, 10 y 9.
- **Distintivo:** en la primera serie del 15 ene.
- **Con lastre:** si el 22 ene se añade una serie hecha de 10 kg × 5, deja de ser de peso corporal y pasa a mostrar los récords con peso:
  - peso máximo: "10 kg × 5 · 22 ene";
  - 1RM: "11,7 kg · 10 kg × 5 · 22 ene";
  - mayor volumen: "50 kg · 22 ene".

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Menú del ejercicio | Ver progreso | Ver progresso | View progress |
| Récords | Récords | Recordes | Records |
| Peso máximo | Peso máximo | Peso máximo | Heaviest weight |
| 1RM | Mejor 1RM estimado | Melhor 1RM estimado | Best estimated 1RM |
| Volumen | Mayor volumen | Maior volume | Highest volume |
| Máx. repeticiones | Máximo de repeticiones | Máximo de repetições | Most reps |
| Reps en una sesión | Más repeticiones en una sesión | Mais repetições em uma sessão | Most reps in a session |
| Unidad de repeticiones | {n} reps | {n} reps | {n} reps |
| Historial | Historial | Histórico | History |
| Distintivo | Récord | Recorde | Record |
| Gráfica sin datos | Entrena este ejercicio al menos 2 días en este periodo para ver la gráfica. | Treine este exercício pelo menos 2 dias neste período para ver o gráfico. | Train this exercise on at least 2 days in this period to see the chart. |
| Vacío | Aún no hay series hechas de este ejercicio. Márcalas como hechas en Hoy para ver tu progreso. | Ainda não há séries feitas deste exercício. Marque-as como feitas em Hoje para ver seu progresso. | No completed sets for this exercise yet. Mark them as done in Today to see your progress. |

Se reutilizan los textos de las specs 005 y 006 para los periodos y los comunes: **Reintentar** y el error de carga. Los nombres de los ejercicios, las fechas y los números salen del idioma activo.

## Navegación

- **Hoy** → en un ejercicio, tocar su nombre o elegir **Ver progreso** en su menú → pantalla de **progreso** de ese ejercicio.
- **Progreso** → volver → **Hoy**, con el mismo día que se mostraba.
- La pantalla de progreso no lleva a ninguna otra.
- No hay acceso al progreso desde **Ejercicios**, **Rutina** ni una pestaña propia (fuera de alcance).

## Casos límite

- **Ejercicio sin series hechas** (recién añadido o con todas sin hacer): el mensaje de RF-12, y ninguna serie con distintivo.
- **Una sola sesión:** se ven los récords y el historial; en lugar de la gráfica, el mensaje de RF-9.
- **Una sola serie hecha en total:** es la que tiene todos los récords y lleva el distintivo.
- **Empates:** RF-14 marca solo la serie más antigua. Igualar un récord no da el distintivo.
- **Peso máximo con el mismo peso:** gana la de más repeticiones. 65 × 5 supera a 65 × 3 aunque sea posterior.
- **Mismo ejercicio dos veces en un día:** es una sesión; su volumen suma las series de ambos y el historial las muestra en el orden del día.
- **Series sin hacer:** no cuentan. Al marcarlas, cuentan (RF-15).
- **Ejercicio de peso corporal que recibe lastre:** pasa a mostrar los récords con peso (ejemplo de Dominadas). Si se quita esa serie, vuelve a medirse en repeticiones.
- **Serie con peso 0 en un ejercicio con peso** (p. ej. un calentamiento sin barra mal apuntado): cuenta para el volumen (0) y no puede tener el peso máximo ni el 1RM mientras haya otra con peso.
- **Ejercicio archivado** (spec 001): su progreso se abre igual desde un entrenamiento donde aparece.
- **Cambio de unidad en Ajustes:** al volver, todo se ve en la nueva unidad. Los datos guardados no cambian.
- **Editar un día pasado en Hoy:** los récords se recalculan y el distintivo puede pasar a otra serie de otro día (RF-15 y RF-16).
- **Cambio de mes y de año, y cambio de hora:** no afectan a las fechas, que son locales y sin hora.

## Cambios en la spec 003

- El menú de cada ejercicio de **Hoy** pasa de tener solo **Quitar ejercicio** a tener **Ver progreso** y **Quitar ejercicio**.
- Tocar el nombre del ejercicio abre su progreso; antes no hacía nada.
- Las series hechas pueden llevar el distintivo 🏆 **Récord**.
- Todo lo demás de la spec 003 sigue igual.

## Fuera de alcance

- Una pestaña **Progreso**, o abrir el progreso desde el catálogo de **Ejercicios** o desde **Rutina**.
- Elegir la métrica de la gráfica (1RM o volumen) o comparar varios ejercicios.
- Volumen semanal o por grupo muscular, y estadísticas generales (total de entrenamientos, tiempo, etc.).
- Récords por número de repeticiones (mejor 3RM, 5RM…).
- Un mensaje o una animación al batir un récord, y un aviso del récord de volumen en Hoy.
- Ir desde una sesión del historial a ese día en **Hoy**.
- Enviar los récords al coach de IA (spec 008).
- Exportar el progreso (v2).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales (la gráfica y el aspecto del distintivo), que se comprueban en el recorrido manual.
- Los ejemplos de esta spec pasan como tests.
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual en el móvil, en es, pt y en, y en kg y lb, aprobado por el autor.
- Las specs 003–006 siguen funcionando: todos sus tests pasan.

## Dudas abiertas

- Ninguna.
