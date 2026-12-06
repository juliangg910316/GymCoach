# Spec 005 — Peso corporal
Estado: implementada

## Contexto y objetivo

Seguir la evolución del peso corporal es uno de los objetivos de la v1 (`docs/ESPECIFICACION.md`) y uno de los datos que el coach de IA usará (spec 008). Hasta ahora la app registra los entrenamientos y la asistencia, pero no el peso.

Esta spec añade una pantalla de **peso corporal**, que se abre desde la pestaña Hoy. En ella se puede:
- registrar un peso por día (hoy o cualquier día pasado);
- editar y borrar los registros;
- ver la evolución en una **gráfica** con el periodo elegido;
- consultar el cambio respecto a hace 7 y 30 días;
- fijar un **peso objetivo** opcional, que se dibuja en la gráfica junto con la distancia que falta.

**Decisión del autor (2026-12-06):** la gráfica puede usar una librería de gráficas externa. Es la dependencia nueva que la constitución pide aprobar, y también podrá servir para la spec 007.

## Usuarios

- El autor, único usuario de la app, que se pesa por la mañana (o algunos días sueltos) y quiere ver si va hacia su objetivo.

## Historias de usuario

- HU-1. Como usuario, quiero apuntar mi peso de hoy en pocos toques para no dejar de hacerlo.
- HU-2. Como usuario, quiero apuntar o corregir el peso de un día pasado para completar lo que olvidé o arreglar un error.
- HU-3. Como usuario, quiero ver una gráfica de mi peso para saber si la tendencia es la que busco.
- HU-4. Como usuario, quiero fijar un peso objetivo y ver cuánto me falta para mantener la motivación.

## Definiciones

- **Hoy**: la fecha local del móvil (nunca UTC), como en las specs anteriores.
- **Registro de peso**: un peso en una fecha. Hay como mucho **uno por día**.
- **Peso actual**: el del registro más reciente.
- **Cambio a 7 días**: peso actual menos el del registro más reciente que esté al menos 7 días antes del peso actual. Si no hay ninguno, no se muestra. El **cambio a 30 días** se calcula igual, con 30 días.
- **Distancia al objetivo**: diferencia, en valor absoluto, entre el peso actual y el objetivo. Si redondeada a 1 decimal en la unidad elegida da 0, el objetivo está **alcanzado**.
- **Periodo de la gráfica**: **30 días** o **90 días** (los que terminan hoy, hoy incluido), o **Todo** (desde el primer registro).
- **Peso válido**: un número mayor o igual que 20 kg y menor o igual que 300 kg (44,1–661,4 lb), con hasta 1 decimal en la unidad elegida. Se acepta coma o punto decimal.

## Requisitos funcionales

### Abrir el peso corporal
- RF-1: EL SISTEMA añade en la barra de la pestaña Hoy un botón **Peso corporal** (icono de báscula) que abre la pantalla de peso corporal.

### Resumen
- RF-2: MIENTRAS haya algún registro, EL SISTEMA muestra arriba el peso actual en la unidad elegida y su fecha (**"78,2 kg · 22 ene"**), junto con el cambio a 7 días y a 30 días con su signo (**"−0,8 kg en 7 días"**, **"−2,8 kg en 30 días"**). Si un cambio no se puede calcular, no se muestra.
- RF-3: MIENTRAS haya un peso objetivo y algún registro, EL SISTEMA muestra la distancia al objetivo (**"A 3,2 kg del objetivo (75 kg)"**) u **"Objetivo alcanzado"**.

### Gráfica
- RF-4: MIENTRAS el periodo elegido tenga al menos 2 registros, EL SISTEMA muestra una gráfica de línea con un punto por registro, con las fechas en el eje horizontal y el peso en la unidad elegida en el vertical.
- RF-5: CUANDO el usuario elige el periodo (**30 días**, **90 días** o **Todo**; por defecto **90 días**), EL SISTEMA muestra en la gráfica solo los registros de ese periodo.
- RF-6: MIENTRAS haya un peso objetivo, EL SISTEMA lo dibuja en la gráfica como una línea horizontal discontinua con su etiqueta, y la escala vertical lo incluye.
- RF-7: CUANDO el usuario toca un punto de la gráfica, EL SISTEMA muestra la fecha y el peso de ese registro.
- RF-8: SI el periodo elegido tiene menos de 2 registros, ENTONCES EL SISTEMA muestra en lugar de la gráfica el mensaje **"Registra al menos 2 pesos en este periodo para ver la gráfica."**

### Lista de registros
- RF-9: EL SISTEMA muestra bajo la gráfica todos los registros, del más reciente al más antiguo, cada uno con su fecha, su peso y la diferencia con el registro anterior (**"−0,4 kg"**; nada en el primero).

### Añadir y editar
- RF-10: CUANDO el usuario toca **Añadir peso**, EL SISTEMA abre un formulario con la **fecha** (por defecto, hoy) y el **peso**, vacío y con el foco puesto. El campo de peso muestra el símbolo de la unidad elegida.
- RF-11: EL SISTEMA solo permite elegir en el formulario hoy o un día pasado.
- RF-12: SI el peso escrito no es válido, ENTONCES EL SISTEMA muestra junto al campo **"Entre 20 y 300 kg"** (o **"Entre 44,1 y 661,4 lb"**) y no deja guardar.
- RF-13: CUANDO el usuario guarda un peso válido, EL SISTEMA lo convierte a kg (redondeado a 2 decimales), lo guarda, cierra el formulario y actualiza el resumen, la gráfica y la lista.
- RF-14: SI la fecha elegida ya tiene un registro, ENTONCES al guardar EL SISTEMA pide confirmación: **"Ya hay un peso del {fecha}. ¿Sustituirlo?"**. Si se confirma, sustituye ese registro; si no, el formulario sigue abierto con lo escrito.
- RF-15: CUANDO el usuario toca un registro de la lista, EL SISTEMA abre el formulario con su fecha y su peso para editarlo. Se puede cambiar el peso y la fecha; si la nueva fecha ya tiene otro registro, se aplica RF-14.

### Borrar
- RF-16: CUANDO el usuario elige **Borrar** en el formulario de un registro existente, EL SISTEMA pide confirmación (**"¿Borrar el peso del {fecha}?"**). Si se confirma, lo borra y vuelve a la pantalla actualizada (RC-5).

### Peso objetivo
- RF-17: CUANDO el usuario elige **Peso objetivo** en el menú de la pantalla, EL SISTEMA abre un formulario con el objetivo actual (o vacío) en la unidad elegida, con la misma validación que RF-12.
- RF-18: CUANDO el usuario guarda un objetivo válido, EL SISTEMA lo guarda en kg y actualiza el resumen y la gráfica. CUANDO lo deja vacío y guarda, o elige **Quitar objetivo**, EL SISTEMA lo quita sin pedir confirmación, porque no se pierde ningún registro.

### Unidades
- RF-19: EL SISTEMA muestra todos los pesos de esta pantalla (resumen, cambios, gráfica, lista, objetivo y formularios) en la unidad elegida en Ajustes, con 1 decimal como máximo, y guarda siempre en kg (RC-4).

### Estados vacíos y errores
- RF-20: MIENTRAS no haya ningún registro, EL SISTEMA muestra **"Aún no has registrado tu peso. Toca Añadir peso para empezar."** con el botón **Añadir peso**. Si hay objetivo, también lo muestra (RC-2).
- RF-21: SI falla la carga, ENTONCES EL SISTEMA muestra un error comprensible con **Reintentar**.
- RF-22: SI falla un guardado o un borrado, ENTONCES EL SISTEMA muestra un error comprensible, deja el formulario abierto con lo escrito y no cambia los datos (RC-1).

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión.
- RNF-2: Las reglas de esta spec (validación del peso, conversión, peso actual, cambios a 7 y 30 días, distancia al objetivo, registros del periodo y diferencia con el anterior) tienen tests automáticos con los ejemplos de esta spec, con "hoy" fijado en el test.
- RNF-3: Registrar el peso de hoy, desde la pestaña Hoy, cuesta como mucho 4 toques más escribir el número: botón de peso, **Añadir peso**, escribir y **Guardar**.
- RNF-4: Con 3 años de registros diarios (unos 1100), la pantalla se abre y el cambio de periodo se muestra en menos de 1 segundo en un móvil de gama media.
- RNF-5: La migración de la base de datos conserva todos los datos de las specs 001–004.

## Ejemplos (para los tests)

Hoy es el **jueves 22 de enero de 2026**. Registros en kg: 20 dic **81,0**; 1 ene **80,0**; 8 ene **79,4**; 15 ene **79,0**; 20 ene **78,6**; 22 ene **78,2**. Objetivo: **75 kg**.

- **Peso actual:** 78,2 kg · 22 ene.
- **Cambio a 7 días:** el registro más reciente en o antes del 15 ene es el del 15 ene, 79,0 → **−0,8 kg**.
- **Cambio a 30 días:** el más reciente en o antes del 23 dic es el del 20 dic, 81,0 → **−2,8 kg**.
- **Objetivo:** "A 3,2 kg del objetivo (75 kg)". Con un peso actual de 75,04 kg → "Objetivo alcanzado".
- **Lista:** 22 ene 78,2 (−0,4) · 20 ene 78,6 (−0,4) · 15 ene 79,0 (−0,4) · 8 ene 79,4 (−0,6) · 1 ene 80,0 (−1) · 20 dic 81,0 (sin diferencia).
- **Periodos:** "30 días" (del 24 dic al 22 ene) incluye 5 registros; "90 días" y "Todo" incluyen los 6.
- **En lb:** el peso actual se muestra como 172,4 lb. Escribir `165` en lb guarda 74,84 kg. Escribir `44` en lb da error, porque son 19,96 kg.
- **Sin registros a 7 días o más:** con un único registro, no se muestra ningún cambio y la gráfica muestra el mensaje de RF-8.

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Botón y título | Peso corporal | Peso corporal | Body weight |
| Peso actual | {peso} · {fecha} | {peso} · {fecha} | {peso} · {fecha} |
| Cambios | {cambio} en 7 días / {cambio} en 30 días | {cambio} em 7 dias / {cambio} em 30 dias | {cambio} in 7 days / {cambio} in 30 days |
| Objetivo | A {distancia} del objetivo ({objetivo}) / Objetivo alcanzado | A {distancia} da meta ({objetivo}) / Meta alcançada | {distancia} to goal ({objetivo}) / Goal reached |
| Periodos | 30 días / 90 días / Todo | 30 dias / 90 dias / Tudo | 30 days / 90 days / All |
| Gráfica sin datos | Registra al menos 2 pesos en este periodo para ver la gráfica. | Registre pelo menos 2 pesos neste período para ver o gráfico. | Log at least 2 weights in this period to see the chart. |
| Añadir | Añadir peso | Adicionar peso | Add weight |
| Campos | Fecha / Peso | Data / Peso | Date / Weight |
| Error de peso | Entre {min} y {max} | Entre {min} e {max} | Between {min} and {max} |
| Sustituir | Ya hay un peso del {fecha}. ¿Sustituirlo? · Sustituir | Já existe um peso de {fecha}. Substituir? · Substituir | There is already a weight for {fecha}. Replace it? · Replace |
| Borrar | ¿Borrar el peso del {fecha}? · Borrar | Apagar o peso de {fecha}? · Apagar | Delete the weight for {fecha}? · Delete |
| Objetivo (menú y formulario) | Peso objetivo / Quitar objetivo | Peso meta / Remover meta | Goal weight / Remove goal |
| Vacío | Aún no has registrado tu peso. Toca Añadir peso para empezar. | Você ainda não registrou seu peso. Toque em Adicionar peso para começar. | You haven't logged your weight yet. Tap Add weight to start. |

Los textos comunes ya existentes se reutilizan: **Guardar**, **Cancelar**, el error de carga con **Reintentar** y el error de guardado. Las fechas siguen el formato corto del idioma activo (`22 ene` / `22 de jan.` / `Jan 22`).

## Navegación

- **Hoy** → botón **Peso corporal** en la barra → pantalla de peso corporal, por encima de la barra inferior.
- En la pantalla de peso corporal:
  - **Añadir peso** (botón flotante) → formulario nuevo.
  - Tocar un registro → formulario de edición, con **Borrar**.
  - Menú ⋮ → **Peso objetivo** → formulario del objetivo, con **Quitar objetivo** si ya hay uno.
  - Volver (flecha o botón atrás del sistema) → **Hoy**, sin cambiar el día que se estaba mostrando.
- Desde los formularios, **Guardar** o **Cancelar** vuelven a la pantalla de peso corporal, que se recarga al guardar o borrar. Salir de un formulario con lo escrito sin guardar no pide confirmación.

## Casos límite

- **Sin registros:** mensaje de RF-20; no hay resumen, cambios ni gráfica.
- **Un solo registro:** se ve el peso actual sin cambios; la gráfica muestra el mensaje de RF-8.
- **Registros con huecos** (p. ej. dos semanas sin pesarse): la gráfica une los puntos que hay y las fechas se reparten según el tiempo real, no en intervalos iguales. Los cambios a 7 y 30 días usan el registro anterior más cercano.
- **El registro más reciente es de hace días:** el peso actual es ese y su fecha lo indica. Los periodos de la gráfica siguen terminando hoy.
- **Mover un registro a una fecha que ya tiene otro:** se pide confirmación (RF-14) y queda solo uno por día.
- **Cambiar la unidad en Ajustes:** al volver, todo se ve en la nueva unidad. Los valores guardados no cambian.
- **Peso límite:** 20 kg y 300 kg son válidos. 19,9 kg, 300,1 kg, 0, un número negativo, el campo vacío y un texto no numérico no lo son.
- **Más de 1 decimal** (`78,25`): no es válido en la unidad elegida, para que lo guardado coincida con lo que se ve.
- **Objetivo igual al peso actual:** "Objetivo alcanzado".
- **Objetivo fuera de la escala de los registros:** la escala vertical se amplía para incluirlo (RF-6).
- **Cambio de mes y de año, y cambio de hora:** no afectan a las fechas, que son locales y sin hora.

## Fuera de alcance

- Varias pesadas por día con hora.
- IMC, altura, porcentaje de grasa u otras composiciones corporales.
- Media móvil o línea de tendencia en la gráfica.
- Dirección del objetivo (perder o ganar) y fecha límite; el objetivo general (perder grasa, ganar músculo…) llega con el coach de IA (spec 008).
- Importar desde Salud (iOS) o Google Fit / Health Connect.
- Recordatorios para pesarse (v2).
- Exportar los registros (v2).
- Enviar el peso al coach de IA (spec 008).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales, que se comprueban en el recorrido manual.
- Las reglas de dominio cubren los ejemplos de esta spec: cambios −0,8 y −2,8, distancia 3,2, objetivo alcanzado, periodos de 5 y 6 registros, conversión de 165 lb a 74,84 kg y los límites del peso, con "hoy" fijado.
- Hay una migración que conserva los datos de las specs 001–004, con su test.
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual del autor en Android o iOS, en es, pt y en, y en kg y lb:
  - registrar el peso de hoy y el de un día pasado;
  - sustituir un día ya registrado;
  - editar y borrar un registro;
  - fijar y quitar el objetivo;
  - cambiar el periodo de la gráfica y tocar un punto;
  - instalar encima de la versión actual sin perder datos.

## Dudas abiertas

- Ninguna. El autor debe revisar:
  - el rango de peso válido (20–300 kg) y que se exija 1 decimal como máximo;
  - el periodo por defecto de la gráfica (90 días);
  - los textos en pt ("Peso meta", "Meta alcançada").
