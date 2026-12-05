# Spec 002 — Rutinas
Estado: implementada

## Contexto y objetivo

Para entrenar con un plan y medir después la constancia (spec 004) y el progreso (spec 007), el usuario necesita **una rutina**: qué ejercicios hace cada día de la semana, con cuántas series, repeticiones y peso objetivo.

La rutina puede ser **semanal** (una semana que se repite) o **mensual** (un ciclo de 4 semanas que se repite, cada una distinta, para subir cargas y descargar en la última). Solo hay una rutina a la vez. Crear otra la sustituye, y ni sustituirla ni borrarla borra los entrenamientos registrados (decisiones de `docs/ESPECIFICACION.md`).

Esta spec también hace realidad el concepto de **ejercicio en uso** de la spec 001: un ejercicio propio que aparece en la rutina se archiva en vez de eliminarse.

## Usuarios

- El autor, único usuario de la app, preparando su plan en casa o consultándolo en el gimnasio.

## Historias de usuario

- HU-1. Como usuario, quiero crear una rutina semanal o mensual para tener un plan que seguir.
- HU-2. Como usuario, quiero asignar a cada día de la semana sus ejercicios con series, repeticiones y peso objetivo para saber qué hacer al llegar al gimnasio.
- HU-3. Como usuario con rutina mensual, quiero copiar una semana en la siguiente y ajustarla para no repetir el trabajo de montar cada semana.
- HU-4. Como usuario, quiero ver la semana actual del ciclo y el día de hoy para saber qué toca.
- HU-5. Como usuario, quiero sustituir o borrar mi rutina sin perder los entrenamientos que ya registré.

## Definiciones

- **Rutina**: plan único del usuario, con nombre, tipo y fecha de inicio. Tiene 1 semana (semanal) o 4 (mensual).
- **Fecha de inicio**: el lunes en que empieza la semana 1 del ciclo.
- **Semana del ciclo de una fecha**: `(semanas completas desde la fecha de inicio) mod (número de semanas) + 1`. En una rutina semanal siempre es 1. Antes de la fecha de inicio no hay semana del ciclo (la rutina aún no ha empezado).
- **Día de la rutina**: cada día de la semana (lunes a domingo) de cada semana del ciclo. Un día con ejercicios es **de entrenamiento**; un día sin ejercicios es **de descanso**.
- **Ejercicio planificado**: un ejercicio del catálogo dentro de un día, con **series** (entero de 1 a 10), **repeticiones objetivo** (entero de 1 a 100) y **peso objetivo** opcional (de 0 a 1000 en la unidad elegida, guardado en kg con las reglas de la spec 001).
- **Hoy**: la fecha local del móvil (nunca UTC).
- **Ejercicio en uso** (completa la definición de la spec 001): un ejercicio propio que aparece en algún día de la rutina actual (y, desde la spec 003, en algún entrenamiento registrado).
- La semana empieza en **lunes** en los tres idiomas.

## Requisitos funcionales

### Pestaña Rutina
- RF-1: EL SISTEMA añade la pestaña **Rutina** como primera pestaña de la barra inferior (Rutina, Ejercicios, Ajustes), y al abrirse la app muestra esta pestaña.
- RF-2: MIENTRAS no haya rutina, EL SISTEMA muestra en la pestaña Rutina un mensaje que explica que aún no hay rutina y un botón **Crear rutina** (RC-2).
- RF-3: MIENTRAS haya rutina, EL SISTEMA muestra su nombre, su tipo y los 7 días (lunes a domingo) de la semana elegida. Cada día muestra su nombre (o **Descanso** si no tiene ejercicios) y su número de ejercicios.
- RF-4: MIENTRAS la rutina sea mensual, EL SISTEMA muestra un selector de semana (1 a 4). Al abrir la pestaña, la semana elegida es la semana del ciclo de hoy, o la 1 si la rutina aún no ha empezado.
- RF-5: MIENTRAS la rutina haya empezado, EL SISTEMA marca la semana del ciclo de hoy en el selector y el día de hoy en la lista de días de esa semana.
- RF-6: MIENTRAS la rutina no haya empezado, EL SISTEMA indica la fecha en que empieza (`Empieza el lunes 8 de diciembre`), en el formato del idioma activo.

### Crear y editar la rutina
- RF-7: CUANDO el usuario toca **Crear rutina** (o **Nueva rutina** y confirma, RF-24), EL SISTEMA abre el formulario de rutina con **Nombre** (vacío), **Tipo** (Semanal o Mensual, por defecto Semanal) y **Fecha de inicio** (por defecto, el lunes de la semana de hoy).
- RF-8: EL SISTEMA solo permite elegir como fecha de inicio un lunes, desde cualquier lunes pasado hasta el lunes de la semana siguiente a hoy.
- RF-9: SI el nombre de la rutina está vacío o solo tiene espacios, ENTONCES EL SISTEMA no guarda y muestra junto al campo **"Escribe un nombre"**. SI tiene más de 40 caracteres (sin contar los espacios de los extremos), ENTONCES muestra **"Máximo 40 caracteres"**.
- RF-10: CUANDO el usuario guarda un formulario de rutina nuevo válido, EL SISTEMA crea la rutina con todos sus días de descanso, vuelve a la pestaña Rutina y la muestra.
- RF-11: CUANDO el usuario elige **Editar rutina** en el menú de la pestaña, EL SISTEMA abre el formulario con el nombre y la fecha de inicio actuales, y el tipo visible pero no editable.
- RF-12: CUANDO el usuario guarda la edición, EL SISTEMA cambia el nombre y la fecha de inicio sin tocar los días ni sus ejercicios, y recalcula la semana del ciclo de hoy.

### Días y ejercicios planificados
- RF-13: CUANDO el usuario toca un día en la pestaña Rutina, EL SISTEMA abre la pantalla de ese día con su **Nombre** (opcional, máximo 40 caracteres) y la lista de sus ejercicios planificados en orden, cada uno con su nombre, series, repeticiones y peso objetivo (si tiene).
- RF-14: CUANDO el usuario toca **Añadir ejercicio** en un día, EL SISTEMA abre el selector de ejercicios: el catálogo sin archivados, agrupado por grupo muscular y con buscador, con las reglas de la spec 001 (RF-4 a RF-11).
- RF-15: CUANDO el usuario elige un ejercicio en el selector, EL SISTEMA pide sus series, repeticiones y peso objetivo (con 3 series, 10 repeticiones y sin peso como valores iniciales) y, al aceptar, lo añade al final del día.
- RF-16: CUANDO el usuario toca un ejercicio planificado, EL SISTEMA permite cambiar sus series, repeticiones y peso objetivo.
- RF-17: SI las series no son un entero de 1 a 10, ENTONCES EL SISTEMA no acepta y muestra **"Entre 1 y 10"**. SI las repeticiones no son un entero de 1 a 100, ENTONCES muestra **"Entre 1 y 100"**. SI el peso no está vacío y no es un número válido (RF-34 de la spec 001) de 0 a 1000, ENTONCES muestra **"Peso no válido"**.
- RF-18: EL SISTEMA muestra y acepta el peso objetivo en la unidad elegida en Ajustes y lo guarda en kg con las reglas de la spec 001 (RF-31 a RF-35): `100 lb` → `45,36 kg`, y en kg se muestra `45,4 kg`.
- RF-19: EL SISTEMA permite reordenar los ejercicios de un día, quitar uno del día y añadir el mismo ejercicio más de una vez. Un día admite como máximo 20 ejercicios; al llegar a 20, **Añadir ejercicio** se desactiva.
- RF-20: CUANDO el usuario toca **Guardar** en la pantalla del día, EL SISTEMA guarda el nombre y los ejercicios en ese orden, vuelve a la pestaña Rutina y muestra el día actualizado. Si el día queda sin ejercicios, se guarda como descanso y sin nombre.
- RF-21: CUANDO el usuario sale de la pantalla del día con cambios sin guardar, EL SISTEMA pregunta **"¿Descartar los cambios?"**. Si confirma, sale sin guardar; si no, sigue en la pantalla. Sin cambios, sale directamente.

### Copiar la semana anterior (rutina mensual)
- RF-22: MIENTRAS la rutina sea mensual y esté elegida la semana 2, 3 o 4, EL SISTEMA ofrece **Copiar la semana anterior**, desactivada si la semana anterior no tiene ningún día de entrenamiento.
- RF-23: CUANDO el usuario copia la semana anterior, EL SISTEMA sustituye los 7 días de la semana elegida por una copia de los de la anterior (nombres, ejercicios, orden, series, repeticiones y peso). SI la semana elegida ya tenía algún día de entrenamiento, ENTONCES antes pide confirmación: **"Se sustituirá lo que hay en la semana {n}."** (RC-5).

### Sustituir y borrar la rutina
- RF-24: CUANDO el usuario elige **Nueva rutina** en el menú, EL SISTEMA pide confirmación: **"La rutina «{nombre}» se sustituirá. Tus entrenamientos registrados no se borran."**. Si confirma, abre el formulario de rutina nuevo; la rutina actual solo se sustituye al guardar la nueva, y cancelar el formulario la conserva.
- RF-25: CUANDO el usuario elige **Borrar rutina** en el menú, EL SISTEMA pide confirmación: **"¿Borrar la rutina «{nombre}»? Tus entrenamientos registrados no se borran."**. Si confirma, la quita y la pestaña muestra el estado sin rutina (RF-2).
- RF-26: CUANDO se sustituye o se borra la rutina, EL SISTEMA no borra ni modifica ningún entrenamiento registrado ni ningún ejercicio del catálogo.

### Ejercicios en uso (relación con la spec 001)
- RF-27: EL SISTEMA considera en uso un ejercicio propio que aparezca en algún día de la rutina actual, de modo que borrarlo desde el catálogo lo archiva (RF-23 de la spec 001) y la rutina lo sigue mostrando con su nombre.
- RF-28: EL SISTEMA no ofrece ejercicios archivados en el selector de ejercicios (RF-14).

### Errores
- RF-29: SI falla la carga de la rutina o de un día, ENTONCES EL SISTEMA muestra un error comprensible con **Reintentar**. SI falla un guardado, una copia o un borrado, ENTONCES muestra un error comprensible y conserva lo que el usuario había introducido (RC-1).

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión y se conserva al cerrar la app (los datos viven en el dispositivo).
- RNF-2: Las reglas de esta spec (semana del ciclo, lunes válidos para la fecha de inicio, validaciones de rutina y de ejercicio planificado, copia de una semana) tienen tests automáticos con los ejemplos de esta spec, con "hoy" fijado en el test.
- RNF-3: Los cambios en las tablas conservan los datos de la spec 001 (catálogo, ejercicios propios y unidades).
- RNF-4: Añadir un ejercicio a un día con los valores iniciales cuesta como mucho 3 toques desde la pantalla del día: **Añadir ejercicio**, elegir el ejercicio y aceptar.

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Pestaña | Rutina | Rotina | Routine |
| Sin rutina | Aún no tienes rutina. Crea una para planificar tus entrenamientos. | Você ainda não tem uma rotina. Crie uma para planejar seus treinos. | You don't have a routine yet. Create one to plan your workouts. |
| Botón crear | Crear rutina | Criar rotina | Create routine |
| Menú | Editar rutina / Nueva rutina / Borrar rutina | Editar rotina / Nova rotina / Excluir rotina | Edit routine / New routine / Delete routine |
| Tipo | Semanal / Mensual (4 semanas) | Semanal / Mensal (4 semanas) | Weekly / Monthly (4 weeks) |
| Campo fecha | Fecha de inicio | Data de início | Start date |
| Semana | Semana {n} | Semana {n} | Week {n} |
| Hoy | Hoy | Hoje | Today |
| Empieza | Empieza el {fecha} | Começa em {fecha} | Starts on {fecha} |
| Descanso | Descanso | Descanso | Rest |
| Nº de ejercicios | {n, plural, =1{1 ejercicio} other{{n} ejercicios}} | {n, plural, =1{1 exercício} other{{n} exercícios}} | {n, plural, =1{1 exercise} other{{n} exercises}} |
| Título del día | {día} · Semana {n} (mensual) / {día} (semanal) | igual | igual |
| Nombre del día | Nombre del día (opcional) | Nome do dia (opcional) | Day name (optional) |
| Añadir | Añadir ejercicio | Adicionar exercício | Add exercise |
| Campos | Series / Repeticiones / Peso objetivo | Séries / Repetições / Peso alvo | Sets / Reps / Target weight |
| Resumen ejercicio | {series} × {reps} · {peso} | igual | igual |
| Errores | Entre 1 y 10 / Entre 1 y 100 / Peso no válido | Entre 1 e 10 / Entre 1 e 100 / Peso inválido | Between 1 and 10 / Between 1 and 100 / Invalid weight |
| Copiar | Copiar la semana anterior | Copiar a semana anterior | Copy previous week |
| Confirmar copia | Se sustituirá lo que hay en la semana {n}. | O conteúdo da semana {n} será substituído. | Week {n} will be replaced. |
| Descartar | ¿Descartar los cambios? / Descartar | Descartar as alterações? / Descartar | Discard changes? / Discard |
| Confirmar nueva | La rutina «{nombre}» se sustituirá. Tus entrenamientos registrados no se borran. | A rotina "{nombre}" será substituída. Seus treinos registrados não serão excluídos. | The routine "{nombre}" will be replaced. Your logged workouts won't be deleted. |
| Confirmar borrar | ¿Borrar la rutina «{nombre}»? Tus entrenamientos registrados no se borran. | Excluir a rotina "{nombre}"? Seus treinos registrados não serão excluídos. | Delete the routine "{nombre}"? Your logged workouts won't be deleted. |

Los nombres de los días de la semana y las fechas salen del formato del idioma activo (lunes / segunda-feira / Monday).

## Navegación

- **Entrada**: al abrir la app se muestra la pestaña **Rutina** (primera de la barra: Rutina, Ejercicios, Ajustes).
- **Rutina sin rutina** → **Crear rutina** → formulario de rutina → **Guardar** (vuelve a Rutina) o volver (sin cambios).
- **Rutina con rutina**:
  - Selector de semana (si es mensual) → lista de días de esa semana.
  - Tocar un día → pantalla del día → **Añadir ejercicio** → selector de ejercicios → datos del ejercicio → vuelve al día; tocar un ejercicio → editar sus datos. **Guardar** o volver (RF-21) → Rutina.
  - **Copiar la semana anterior** (semanas 2–4 de una mensual).
  - Menú: **Editar rutina** (formulario), **Nueva rutina** (confirmación → formulario), **Borrar rutina** (confirmación).
- El formulario de rutina, la pantalla del día y el selector de ejercicios se abren por encima de la barra inferior.
- Las pestañas Ejercicios y Ajustes siguen igual que en la spec 001.

## Casos límite

- **Hoy es domingo**: pertenece a la semana que empezó el lunes anterior.
- **Fecha de inicio el lunes siguiente a hoy**: la rutina no ha empezado; no se marca ni semana ni día de hoy, se muestra RF-6 y el selector empieza en la semana 1.
- **Cambiar la fecha de inicio** de una mensual: la semana del ciclo de hoy cambia (p. ej., de semana 3 a semana 1); los días y ejercicios no cambian.
- **Cambio de mes y de año**: el ciclo continúa sin saltos (inicio el lunes 29 de diciembre de 2025, hoy jueves 22 de enero de 2026 → 3 semanas completas → semana 4).
- **Cambio de hora (horario de verano)**: no altera la semana del ciclo, que se calcula con fechas locales sin hora.
- **Ciclo mensual repetido**: hoy, 5 semanas después del inicio → semana 2 (`5 mod 4 + 1`).
- **Ejercicio archivado en la rutina**: se sigue mostrando con su nombre; no aparece en el selector para añadirlo de nuevo.
- **Cambio de unidad de peso**: un peso objetivo de `45,36 kg` se ve como `100 lb` tras cambiar a lb; no se modifica lo guardado.
- **Peso objetivo vacío**: el ejercicio se muestra sin peso (`4 × 10`).
- **Peso objetivo 0**: válido (peso corporal); se muestra `0 kg`.
- **Rutina con todos los días de descanso**: permitida.
- **Copiar sobre una semana vacía**: no pide confirmación.
- **Nombre de día solo con espacios**: se guarda sin nombre.
- **Borrar la rutina con días que usan un ejercicio propio archivado**: el ejercicio sigue archivado (no hay forma de recuperarlo, spec 001).

## Fuera de alcance

- Varias rutinas a la vez, historial de rutinas antiguas o recuperar una rutina borrada.
- Cambiar el tipo (semanal ↔ mensual) de una rutina existente: se crea una nueva.
- Ciclos de más de 4 semanas o semanas que no empiecen en lunes.
- Rangos de repeticiones (8–12), tiempo de descanso, superseries, notas o técnica por ejercicio.
- Copiar un día suelto o copiar una semana sobre otra que no sea la siguiente.
- Mover un día de entrenamiento a otro día de la semana.
- Registrar lo que se ha entrenado (spec 003) y la adherencia (spec 004).
- Importar una rutina sugerida por la IA (spec 008).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales, que se comprueban en el recorrido manual.
- Existe una migración que conserva los datos de la spec 001, con su test.
- Un ejercicio propio usado en la rutina se archiva al borrarlo desde el catálogo (test en la base de datos real; completa el pendiente de la spec 001).
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual del autor en Android o iOS: crear una rutina mensual, rellenar la semana 1, copiarla a la 2 y ajustar pesos en lb; ver la semana y el día de hoy; editar la fecha de inicio; sustituir y borrar la rutina; en es, pt y en.

## Dudas abiertas

- Ninguna. El autor debe revisar los textos de la interfaz y los valores iniciales (3 × 10, sin peso) antes de aprobar.
