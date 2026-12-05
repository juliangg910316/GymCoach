# Spec 003 — Entrenamientos
Estado: implementada

## Contexto y objetivo

Con la rutina planificada (spec 002), falta lo esencial en el gimnasio: **apuntar lo que de verdad se hace**, ejercicio a ejercicio y serie a serie, con su peso y sus repeticiones. Sin ese registro no hay constancia (spec 004), progreso (spec 007) ni datos para el coach de IA (spec 008).

El registro tiene que ser rápido con el móvil en la mano entre series. Por eso parte de lo previsto en la rutina para ese día (series ya rellenas con el objetivo), cada serie se marca como hecha con un toque, todo se guarda al momento y, junto a cada ejercicio, se ve lo que se hizo la última vez como referencia.

También se puede entrenar algo distinto de lo previsto: quitar o añadir ejercicios, cambiar pesos y repeticiones, o entrenar un día de descanso. Y se puede registrar o corregir el entrenamiento de cualquier día pasado (decisiones de `docs/ESPECIFICACION.md`).

## Usuarios

- El autor, único usuario de la app, en el gimnasio entre series o en casa completando un día que se le olvidó apuntar.

## Historias de usuario

- HU-1. Como usuario, quiero abrir la app y ver directamente lo que toca hoy para empezar a entrenar sin buscar nada.
- HU-2. Como usuario, quiero marcar cada serie como hecha con un toque, ajustando el peso o las repeticiones si cambian, para registrar el entrenamiento sin interrumpirlo.
- HU-3. Como usuario, quiero ver lo que hice la última vez en cada ejercicio para decidir si subo el peso.
- HU-4. Como usuario, quiero quitar o añadir ejercicios, o entrenar un día de descanso, para registrar lo que hice de verdad aunque no coincida con el plan.
- HU-5. Como usuario, quiero registrar o corregir el entrenamiento de un día pasado para que mis datos estén completos.
- HU-6. Como usuario, quiero que nada se pierda si la app se cierra o el móvil se bloquea a mitad del entrenamiento.

## Definiciones

- **Hoy**: la fecha local del móvil (nunca UTC), como en la spec 002.
- **Día mostrado**: la fecha cuyo entrenamiento se ve en la pestaña Hoy: hoy o un día pasado. Nunca un día futuro.
- **Lo previsto**: los ejercicios planificados en la rutina actual para el día de la semana y la semana del ciclo del día mostrado (spec 002). No hay nada previsto si no hay rutina, si la rutina aún no había empezado en esa fecha o si ese día es de descanso.
- **Entrenamiento del día**: lo registrado en una fecha: sus ejercicios, en orden, y las series de cada uno. Cada **serie** tiene **peso** (de 0 a 1000 en la unidad elegida, guardado en kg con las reglas de la spec 001; 0 es peso corporal), **repeticiones** (entero de 1 a 100) y si está **hecha**.
- **Entrenamiento guardado**: el de un día en el que el usuario ha hecho al menos un cambio (marcar una serie, cambiar un valor, añadir o quitar algo). Mientras un día no tiene entrenamiento guardado, la pantalla muestra lo previsto tal como está en la rutina en ese momento.
- **Día entrenado**: un día con al menos una serie hecha. Un día con algo previsto y sin ninguna serie hecha es una **falta** (se mostrará en la spec 004).
- **La última vez** de un ejercicio: el día anterior al día mostrado más reciente en el que ese ejercicio tiene al menos una serie hecha.
- **Ejercicio en uso** (completa la definición de las specs 001 y 002): un ejercicio propio que aparece en algún día de la rutina actual **o en algún entrenamiento guardado**.

## Requisitos funcionales

### Pestaña Hoy y elección del día
- RF-1: EL SISTEMA añade la pestaña **Hoy** como primera pestaña de la barra inferior (Hoy, Rutina, Ejercicios, Ajustes), y al abrirse la app muestra esta pestaña con hoy como día mostrado. (Cambia RF-1 de la spec 002: Rutina pasa a ser la segunda pestaña y deja de ser la inicial.)
- RF-2: EL SISTEMA muestra en la cabecera la fecha del día mostrado en el formato del idioma activo (`jueves, 4 de diciembre`), precedida de **Hoy** si es hoy, y, si hay algo previsto, el nombre del día de la rutina y, en una rutina mensual, la semana del ciclo (`Pecho y tríceps · Semana 2`).
- RF-3: CUANDO el usuario toca la flecha **anterior** o **siguiente**, EL SISTEMA muestra el día anterior o el siguiente. La flecha **siguiente** está desactivada cuando el día mostrado es hoy.
- RF-4: CUANDO el usuario toca la fecha de la cabecera, EL SISTEMA abre un calendario que solo permite elegir hoy o un día pasado, y muestra el día elegido.
- RF-5: MIENTRAS el día mostrado no sea hoy, EL SISTEMA ofrece un botón **Hoy** que vuelve a hoy.
- RF-6: MIENTRAS el día mostrado sea un día entrenado, EL SISTEMA lo indica en la cabecera con **Entrenado**.

### Lo previsto y el día sin nada previsto
- RF-7: CUANDO se muestra un día sin entrenamiento guardado y con algo previsto, EL SISTEMA muestra los ejercicios previstos en su orden; cada uno con tantas series como las planificadas, todas sin hacer, con las repeticiones objetivo y el peso objetivo ya escritos (peso vacío si el plan no tiene peso).
- RF-8: CUANDO se muestra un día sin entrenamiento guardado y sin nada previsto, EL SISTEMA muestra un mensaje que explica que no hay nada previsto para ese día y un botón **Añadir ejercicio** (RC-2). El mensaje distingue si no hay rutina (**Aún no tienes rutina**) o si es un día de descanso (**Día de descanso**).
- RF-9: CUANDO el usuario hace el primer cambio en un día sin entrenamiento guardado, EL SISTEMA guarda como entrenamiento de ese día todo lo que se ve en pantalla (lo previsto más el cambio). Desde ese momento, el entrenamiento de ese día ya no cambia si se edita la rutina.
- RF-10: CUANDO se muestra un día con entrenamiento guardado, EL SISTEMA muestra exactamente lo guardado, aunque la rutina haya cambiado o se haya borrado.

### Registrar las series
- RF-11: EL SISTEMA muestra cada serie con su número, su peso (en la unidad elegida), sus repeticiones y un control para marcarla como **hecha**.
- RF-12: CUANDO el usuario marca una serie como hecha, EL SISTEMA la guarda como hecha con el peso y las repeticiones que se ven. Marcar una serie con los valores precargados cuesta un solo toque.
- RF-13: CUANDO el usuario desmarca una serie hecha, EL SISTEMA la guarda como no hecha y conserva su peso y sus repeticiones.
- RF-14: CUANDO el usuario cambia el peso o las repeticiones de una serie (hecha o no) con un valor válido, EL SISTEMA guarda el cambio.
- RF-15: SI las repeticiones no son un entero de 1 a 100, ENTONCES EL SISTEMA no guarda ese valor y muestra junto al campo **"Entre 1 y 100"**. SI el peso no es un número válido (RF-34 de la spec 001) de 0 a 1000, ENTONCES no lo guarda y muestra **"Peso no válido"**. Mientras una serie tenga un valor no válido, no se puede marcar como hecha.
- RF-16: SI el peso de una serie está vacío, ENTONCES EL SISTEMA lo guarda como 0 (peso corporal).
- RF-17: EL SISTEMA muestra y acepta el peso en la unidad elegida en Ajustes y lo guarda en kg con las reglas de la spec 001 (RF-31 a RF-35): `100 lb` → `45,36 kg`; un peso objetivo de `45,36 kg` se precarga como `100` en lb y como `45,36` en kg.
- RF-18: CUANDO el usuario toca **Añadir serie** en un ejercicio, EL SISTEMA añade al final una serie sin hacer con el peso y las repeticiones de la última serie de ese ejercicio (o 10 repeticiones y peso vacío si no tiene ninguna). Un ejercicio admite como máximo 10 series; al llegar a 10, **Añadir serie** se desactiva.
- RF-19: EL SISTEMA permite quitar una serie **no hecha**. Una serie hecha no se puede quitar: primero hay que desmarcarla (así nunca se borra una serie hecha por accidente, RC-5).

### Entrenar algo distinto de lo previsto
- RF-20: CUANDO el usuario toca **Añadir ejercicio**, EL SISTEMA abre el selector de ejercicios de la spec 002 (catálogo sin archivados, agrupado y con buscador) y, al elegir uno, lo añade al final del entrenamiento con 3 series sin hacer de 10 repeticiones y peso vacío. Un día admite como máximo 20 ejercicios; al llegar a 20, **Añadir ejercicio** se desactiva.
- RF-21: EL SISTEMA permite añadir el mismo ejercicio más de una vez en un día.
- RF-22: CUANDO el usuario quita un ejercicio sin series hechas, EL SISTEMA lo quita sin preguntar. SI el ejercicio tiene alguna serie hecha, ENTONCES antes pide confirmación: **"¿Quitar «{ejercicio}» y sus series hechas?"** (RC-5).
- RF-23: CUANDO el entrenamiento guardado de un día se queda sin ejercicios, EL SISTEMA lo muestra vacío con el botón **Añadir ejercicio**, sin volver a mostrar lo previsto.

### La última vez
- RF-24: MIENTRAS un ejercicio tenga una "última vez", EL SISTEMA muestra bajo su nombre una línea con su fecha y sus series hechas, en orden y en la unidad elegida: **"La última vez (12 ene): 60 kg × 8 · 60 kg × 8 · 57,5 kg × 7"**. Las series con peso 0 se muestran solo con sus repeticiones (`× 12`). Si no tiene, no se muestra nada.
- RF-25: EL SISTEMA busca la última vez por ejercicio del catálogo, en cualquier entrenamiento anterior al día mostrado, esté o no previsto en la rutina.

### Guardado y ejercicios en uso
- RF-26: EL SISTEMA guarda cada cambio en el momento en que se hace, sin botón **Guardar**; al cambiar de día, de pestaña o cerrar la app no hay nada pendiente de guardar.
- RF-27: EL SISTEMA considera en uso un ejercicio propio que aparezca en algún entrenamiento guardado, de modo que borrarlo desde el catálogo lo archiva (RF-23 de la spec 001) y los entrenamientos lo siguen mostrando con su nombre.
- RF-28: CUANDO se sustituye o se borra la rutina (spec 002), EL SISTEMA no modifica ningún entrenamiento guardado.

### Errores
- RF-29: SI falla la carga del día, ENTONCES EL SISTEMA muestra un error comprensible con **Reintentar**.
- RF-30: SI falla el guardado de un cambio, ENTONCES EL SISTEMA muestra **"No se pudo guardar. Inténtalo de nuevo."**, conserva en pantalla lo que el usuario introdujo (RC-1) y no da la serie por hecha hasta que se guarde.

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión. Un cambio confirmado en pantalla se conserva aunque la app se cierre o el móvil se reinicie justo después.
- RNF-2: Registrar un ejercicio previsto de 4 series sin cambiar los valores cuesta 4 toques (uno por serie), desde la pestaña Hoy y sin abrir otra pantalla.
- RNF-3: Las reglas de esta spec (lo previsto para una fecha, día entrenado, la última vez, validaciones de una serie, valores de una serie añadida) tienen tests automáticos con los ejemplos de esta spec, con "hoy" fijado en el test.
- RNF-4: Los cambios en los datos conservan todo lo de las specs 001 y 002 (catálogo, ejercicios propios, unidades, idioma y rutina).

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Pestaña | Hoy | Hoje | Today |
| Cabecera hoy | Hoy · {fecha} | Hoje · {fecha} | Today · {fecha} |
| Volver a hoy | Hoy | Hoje | Today |
| Entrenado | Entrenado | Treinado | Done |
| Sin rutina | Aún no tienes rutina. Añade ejercicios para registrar lo que entrenas. | Você ainda não tem uma rotina. Adicione exercícios para registrar seu treino. | You don't have a routine yet. Add exercises to log your workout. |
| Descanso | Día de descanso. Si entrenas igualmente, añade un ejercicio. | Dia de descanso. Se for treinar mesmo assim, adicione um exercício. | Rest day. If you train anyway, add an exercise. |
| Sin ejercicios (guardado vacío) | No hay ejercicios en este entrenamiento. | Não há exercícios neste treino. | There are no exercises in this workout. |
| Añadir ejercicio | Añadir ejercicio | Adicionar exercício | Add exercise |
| Añadir serie | Añadir serie | Adicionar série | Add set |
| Columnas | Serie / Peso / Reps | Série / Peso / Reps | Set / Weight / Reps |
| Última vez | La última vez ({fecha}): {series} | Da última vez ({fecha}): {series} | Last time ({fecha}): {series} |
| Quitar ejercicio | Quitar ejercicio | Remover exercício | Remove exercise |
| Confirmar quitar | ¿Quitar «{ejercicio}» y sus series hechas? | Remover "{ejercicio}" e as séries feitas? | Remove "{ejercicio}" and its completed sets? |
| Errores | Entre 1 y 100 / Peso no válido / No se pudo guardar. Inténtalo de nuevo. | Entre 1 e 100 / Peso inválido / Não foi possível salvar. Tente novamente. | Between 1 and 100 / Invalid weight / Couldn't save. Please try again. |

Las fechas, los nombres de los días y los números salen del formato del idioma activo. Los textos de errores y de **Añadir ejercicio** ya existen (specs 001 y 002) y se reutilizan.

## Navegación

- **Entrada**: al abrir la app se muestra la pestaña **Hoy** (primera de la barra: Hoy, Rutina, Ejercicios, Ajustes) con hoy como día mostrado.
- **Pestaña Hoy**:
  - Flechas anterior/siguiente, fecha (calendario) y **Hoy** para cambiar de día (RF-3 a RF-5).
  - Lista de ejercicios del día, cada uno con sus series, **Añadir serie** y su menú (**Quitar ejercicio**).
  - **Añadir ejercicio** → selector de ejercicios (el de la spec 002) → vuelve a Hoy con el ejercicio añadido.
- Al volver a la pestaña Hoy desde otra pestaña, se sigue mostrando el mismo día, recargado (por si cambió la rutina o el catálogo).
- Las pestañas Rutina, Ejercicios y Ajustes siguen igual que en las specs 001 y 002.

## Casos límite

- **Entrenar pasada la medianoche**: el día mostrado no cambia mientras la pantalla está abierta; las series se guardan en la fecha que se ve. Al volver a abrir la app, hoy es el nuevo día.
- **Día pasado sin entrenamiento guardado**: muestra lo previsto según la rutina **actual** y la semana del ciclo de esa fecha; si la rutina aún no había empezado en esa fecha, no hay nada previsto.
- **Editar la rutina después de registrar**: el entrenamiento guardado no cambia (RF-9, RF-10); un día sin guardar refleja la rutina nueva.
- **Abrir un día y no tocar nada**: no se guarda nada; no cuenta como entrenado ni crea datos.
- **Todas las series sin hacer** en un entrenamiento guardado: el día no es entrenado (es falta si había algo previsto).
- **Peso 0** (dominadas, fondos): válido; se ve `0` en el campo y `× 12` en la línea de la última vez.
- **Cambio de unidad de peso**: un peso guardado de `45,36 kg` se ve como `100` en lb; no se modifica lo guardado.
- **Mismo ejercicio dos veces en un día**: son dos ejercicios independientes; para la última vez de un día posterior cuentan las series hechas de ambos, en el orden del día.
- **Ejercicio archivado** en lo previsto o en un entrenamiento guardado: se muestra con su nombre; no aparece en el selector para añadirlo.
- **Ejercicio en la rutina con 10 series**: se precargan las 10 y **Añadir serie** ya está desactivado.
- **Valor no válido y cambio de día**: el valor no válido no se guarda; al volver, el campo muestra el último valor guardado.
- **Hoy es el primer día de uso**: no hay última vez en ningún ejercicio.

## Fuera de alcance

- Registrar días futuros.
- Reordenar los ejercicios del entrenamiento o cambiar un ejercicio por otro (se quita y se añade).
- Volver a lo previsto tras cambiar el entrenamiento, o copiar el entrenamiento de otro día.
- Notas por día, por ejercicio o por serie; RPE, tiempo, distancia, series de calentamiento o superseries.
- Temporizador de descanso (v2) y recordatorios (v2).
- Calendario de asistencia, faltas y adherencia (spec 004).
- Récords, volumen y gráficas por ejercicio (spec 007).
- Borrar de una vez el entrenamiento completo de un día (se quitan sus ejercicios uno a uno).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales, que se comprueban en el recorrido manual.
- Existe una migración que conserva los datos de las specs 001 y 002, con su test.
- Un ejercicio propio usado solo en un entrenamiento guardado se archiva al borrarlo desde el catálogo (test en la base de datos real).
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual del autor en Android o iOS: registrar el entrenamiento de hoy desde lo previsto (marcar series, cambiar un peso en lb, añadir una serie y un ejercicio); cerrar la app a mitad y comprobar que nada se pierde; ver la última vez al día siguiente; registrar un día pasado de descanso; en es, pt y en.

## Dudas abiertas

- Ninguna. El autor debe revisar los textos de la interfaz, los valores de una serie o un ejercicio añadidos (RF-18, RF-20), los límites (10 series por ejercicio, 20 ejercicios por día) y que una serie hecha no se pueda quitar sin desmarcarla (RF-19) antes de aprobar.
