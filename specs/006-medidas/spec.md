# Spec 006 — Medidas corporales
Estado: implementada

## Contexto y objetivo

Seguir la evolución de las medidas corporales (cintura, pecho, brazos…) es, junto con el peso, uno de los objetivos de la v1 (`docs/ESPECIFICACION.md`). Muchas veces dice más del progreso que la báscula. También es uno de los datos que usará el coach de IA (spec 008).

Esta spec añade las **medidas** a la pantalla de peso corporal de la spec 005. La pantalla pasa a llamarse **Cuerpo** y tiene dos pestañas internas:
- **Peso**: todo lo de la spec 005, sin cambios.
- **Medidas**: una sesión de medidas por fecha, con un campo por zona; una lista con la última medida de cada zona y su cambio; y, por zona, una gráfica y su historial, donde se editan o borran.

## Usuarios

- El autor, único usuario de la app, que se mide con una cinta cada cierto tiempo (p. ej. cada dos semanas) y quiere ver si las medidas van en la dirección que busca.

## Historias de usuario

- HU-1. Como usuario, quiero apuntar de una vez todas las medidas que me he tomado hoy para no repetir la fecha zona a zona.
- HU-2. Como usuario, quiero ver la última medida de cada zona y cuánto ha cambiado para saber de un vistazo cómo voy.
- HU-3. Como usuario, quiero ver la gráfica de una zona para seguir su tendencia en el tiempo.
- HU-4. Como usuario, quiero corregir o borrar una medida para arreglar un error.

## Definiciones

- **Hoy**: la fecha local del móvil (nunca UTC), como en las specs anteriores.
- **Zona**: una de estas 11, en este orden fijo:
  1. Cuello.
  2. Hombros.
  3. Pecho.
  4. Cintura.
  5. Cadera.
  6. Brazo izquierdo.
  7. Brazo derecho.
  8. Antebrazo.
  9. Muslo izquierdo.
  10. Muslo derecho.
  11. Gemelo.

  No hay zonas propias.
- **Medida**: el valor de una zona en una fecha. Hay como mucho **una por zona y día**.
- **Sesión de medidas**: las medidas de varias zonas que se guardan a la vez con la misma fecha.
- **Última medida de una zona**: la más reciente de esa zona.
- **Cambio respecto a la anterior**: última medida menos la medida anterior de la misma zona. Si solo hay una medida, no existe.
- **Cambio desde la primera**: última medida menos la primera medida de la zona. Solo se muestra si la primera no es también la anterior, para no repetir el mismo número.
- **Medida válida**: un número entre 5 y 300 cm, ambos incluidos (2–118,1 in), con 1 decimal como máximo en la unidad elegida. Se acepta coma o punto decimal.
- **Periodo de la gráfica**: 30 días, 90 días o Todo, como en la spec 005.

## Requisitos funcionales

### Pantalla Cuerpo
- RF-1: EL SISTEMA cambia el nombre del botón de la barra de Hoy y el título de la pantalla de la spec 005 de **Peso corporal** a **Cuerpo**, con el mismo icono.
- RF-2: EL SISTEMA muestra en la pantalla Cuerpo dos pestañas, **Peso** y **Medidas**. Al abrirse muestra **Peso**.
- RF-3: MIENTRAS está elegida la pestaña **Peso**, EL SISTEMA muestra todo lo de la spec 005: resumen, gráfica, lista, **Añadir peso** y el menú con **Peso objetivo**.
- RF-4: MIENTRAS está elegida la pestaña **Medidas**, EL SISTEMA muestra el botón **Añadir medidas** en lugar de **Añadir peso**, y no muestra el menú del objetivo.

### Lista de zonas
- RF-5: EL SISTEMA muestra en la pestaña **Medidas** una fila por cada zona con alguna medida, en el orden fijo de las zonas. Cada fila lleva:
  - el nombre de la zona;
  - su última medida con la fecha (**"84,5 cm · 22 ene"**);
  - el cambio respecto a la anterior (**"−0,7 cm"**);
  - el cambio desde la primera (**"−1,5 cm desde 5 ene"**).

  Los cambios que no existen no se muestran.
- RF-6: CUANDO el usuario toca una zona, EL SISTEMA abre su pantalla de detalle.

### Detalle de una zona
- RF-7: EL SISTEMA muestra en el detalle de una zona su nombre como título, el selector de periodo (**30 días**, **90 días** por defecto, o **Todo**) y una gráfica de línea con sus medidas del periodo, como la del peso:
  - las fechas reales en el eje horizontal;
  - la medida en la unidad elegida en el eje vertical;
  - la fecha y el valor al tocar un punto.
- RF-8: SI el periodo elegido tiene menos de 2 medidas de la zona, ENTONCES EL SISTEMA muestra en lugar de la gráfica **"Registra al menos 2 medidas en este periodo para ver la gráfica."**
- RF-9: EL SISTEMA muestra bajo la gráfica el historial de la zona, de la más reciente a la más antigua, cada medida con su fecha, su valor y la diferencia con la anterior (nada en la primera).

### Añadir una sesión de medidas
- RF-10: CUANDO el usuario toca **Añadir medidas**, EL SISTEMA abre un formulario con:
  - la **fecha** (por defecto, hoy; solo se puede elegir hoy o un día pasado);
  - un campo por zona, vacío, en el orden fijo, con el símbolo de la unidad elegida.
- RF-11: SI algún campo escrito no es válido, ENTONCES EL SISTEMA muestra junto a ese campo **"Entre 5 y 300 cm"** (o **"Entre 2 y 118,1 in"**) y no deja guardar.
- RF-12: SI todos los campos están vacíos, ENTONCES EL SISTEMA no deja guardar y muestra **"Escribe al menos una medida."**
- RF-13: CUANDO el usuario guarda con al menos un campo escrito y todos los escritos válidos, EL SISTEMA:
  - guarda en cm, redondeadas a 2 decimales, todas las medidas escritas con la fecha elegida, a la vez;
  - ignora los campos vacíos;
  - cierra el formulario y actualiza la lista.
- RF-14: SI alguna de las zonas escritas ya tiene una medida en esa fecha, ENTONCES al guardar EL SISTEMA pide confirmación nombrándolas: **"Ya hay medidas del {fecha} en: Cintura, Pecho. ¿Sustituirlas?"**.
  - Si se confirma, sustituye esas medidas y guarda las demás.
  - Si no, el formulario sigue abierto con lo escrito.

### Editar y borrar
- RF-15: CUANDO el usuario toca una medida del historial de una zona, EL SISTEMA abre un formulario con su fecha y su valor. Se puede cambiar el valor y la fecha (hoy o pasada), con la misma validación que RF-11. Si la nueva fecha ya tiene una medida de esa zona, se pide confirmación para sustituirla.
- RF-16: CUANDO el usuario elige **Borrar** en ese formulario, EL SISTEMA pide confirmación (**"¿Borrar la medida de {zona} del {fecha}?"**). Si se confirma, la borra y actualiza el detalle y la lista (RC-5).
- RF-17: CUANDO se borra la última medida de una zona, EL SISTEMA cierra su detalle, vuelve a la pestaña **Medidas** y esa zona deja de aparecer en la lista.

### Unidades
- RF-18: EL SISTEMA muestra todas las medidas (lista, detalle, gráfica, historial y formularios) en la unidad elegida en Ajustes (cm o in), con 1 decimal como máximo, y guarda siempre en cm (RC-4).

### Estados vacíos y errores
- RF-19: MIENTRAS no haya ninguna medida, EL SISTEMA muestra en la pestaña **Medidas** el mensaje **"Aún no has registrado medidas. Toca Añadir medidas para empezar."** (RC-2).
- RF-20: SI falla la carga de las medidas, ENTONCES EL SISTEMA muestra en la pestaña **Medidas** (o en el detalle) un error comprensible con **Reintentar**, sin afectar a la pestaña **Peso**.
- RF-21: SI falla un guardado o un borrado, ENTONCES EL SISTEMA muestra un error comprensible, deja el formulario abierto con lo escrito y no cambia los datos (RC-1).

## Requisitos no funcionales

- RNF-1: Todo funciona sin conexión.
- RNF-2: Las reglas de esta spec tienen tests automáticos con los ejemplos de esta spec, con "hoy" fijado en el test:
  - validación y conversión de una medida;
  - última medida de cada zona;
  - cambios respecto a la anterior y desde la primera;
  - medidas del periodo;
  - diferencias del historial;
  - detección de las zonas que ya tienen medida en una fecha.
- RNF-3: Registrar una sesión de 3 medidas desde la pestaña Hoy cuesta como mucho 4 toques, más escribir los 3 números y pasar de un campo a otro: botón **Cuerpo**, pestaña **Medidas**, **Añadir medidas** y **Guardar**.
- RNF-4: Con 3 años de sesiones quincenales de las 11 zonas (unas 850 medidas), la pestaña y el detalle de una zona se muestran en menos de 1 segundo en un móvil de gama media.
- RNF-5: La migración de la base de datos conserva todos los datos de las specs 001–005.

## Ejemplos (para los tests)

Hoy es el **jueves 22 de enero de 2026**. Medidas en cm:
- **Cintura:** 5 ene **86,0**; 19 ene **85,2**; 22 ene **84,5**.
- **Pecho:** 5 ene **100,0**; 22 ene **101,0**.
- **Brazo derecho:** 22 ene **36,5**.

- **Lista**, en el orden de las zonas: Pecho, Cintura, Brazo derecho. Las demás zonas no aparecen.
  - **Pecho:** "101 cm · 22 ene", "+1 cm". No muestra el cambio desde la primera, porque la primera es también la anterior.
  - **Cintura:** "84,5 cm · 22 ene", "−0,7 cm", "−1,5 cm desde 5 ene".
  - **Brazo derecho:** "36,5 cm · 22 ene", sin cambios.
- **Detalle de Cintura:**
  - "30 días" (del 24 dic al 22 ene) incluye las 3 medidas y muestra la gráfica.
  - Historial: 22 ene 84,5 (−0,7) · 19 ene 85,2 (−0,8) · 5 ene 86 (sin diferencia).
- **Sesión del 22 ene** con Cintura **84** y Cuello **38**: pide confirmación por **Cintura**, que ya tiene medida ese día, y no por Cuello. Al confirmar, Cintura pasa a 84 y Cuello aparece en la lista, antes que Pecho.
- **En in:**
  - Cintura se muestra como 33,3 in.
  - Escribir `33` in guarda 83,82 cm.
  - Escribir `1,9` in da error, porque son 4,83 cm.
- **Borrar** la única medida de Brazo derecho cierra su detalle, y la zona desaparece de la lista.

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Botón y título | Cuerpo | Corpo | Body |
| Pestañas | Peso / Medidas | Peso / Medidas | Weight / Measurements |
| Zonas | Cuello / Hombros / Pecho / Cintura / Cadera / Brazo izquierdo / Brazo derecho / Antebrazo / Muslo izquierdo / Muslo derecho / Gemelo | Pescoço / Ombros / Peito / Cintura / Quadril / Braço esquerdo / Braço direito / Antebraço / Coxa esquerda / Coxa direita / Panturrilha | Neck / Shoulders / Chest / Waist / Hips / Left arm / Right arm / Forearm / Left thigh / Right thigh / Calf |
| Última medida | {medida} · {fecha} | {medida} · {fecha} | {medida} · {fecha} |
| Desde la primera | {cambio} desde {fecha} | {cambio} desde {fecha} | {cambio} since {fecha} |
| Añadir | Añadir medidas | Adicionar medidas | Add measurements |
| Editar | Editar medida | Editar medida | Edit measurement |
| Error de medida | Entre {min} y {max} {unidad} | Entre {min} e {max} {unidad} | Between {min} and {max} {unidad} |
| Ninguna escrita | Escribe al menos una medida. | Escreva pelo menos uma medida. | Enter at least one measurement. |
| Sustituir | Ya hay medidas del {fecha} en: {zonas}. ¿Sustituirlas? · Sustituir | Já existem medidas de {fecha} em: {zonas}. Substituir? · Substituir | There are already measurements for {fecha} in: {zonas}. Replace them? · Replace |
| Borrar | ¿Borrar la medida de {zona} del {fecha}? · Borrar | Apagar a medida de {zona} de {fecha}? · Apagar | Delete the {zona} measurement for {fecha}? · Delete |
| Gráfica sin datos | Registra al menos 2 medidas en este periodo para ver la gráfica. | Registre pelo menos 2 medidas neste período para ver o gráfico. | Log at least 2 measurements in this period to see the chart. |
| Vacío | Aún no has registrado medidas. Toca Añadir medidas para empezar. | Você ainda não registrou medidas. Toque em Adicionar medidas para começar. | You haven't logged any measurements yet. Tap Add measurements to start. |

Se reutilizan los textos de la spec 005 para los periodos, el campo **Fecha**, **Sustituir** y **Borrar**, y los comunes: **Guardar**, **Cancelar**, **Reintentar** y los errores de carga y guardado.

## Navegación

- **Hoy** → botón **Cuerpo** → pantalla **Cuerpo**, en la pestaña **Peso**.
- Pestañas **Peso** | **Medidas**: se cambia tocándolas o deslizando.
- **Medidas**:
  - **Añadir medidas** (botón flotante) → formulario de la sesión.
  - Tocar una zona → **detalle de la zona**.
- **Detalle de la zona**:
  - tocar una medida → formulario de edición, con **Borrar**;
  - volver → pestaña **Medidas**.
- Volver desde **Cuerpo** → **Hoy**, sin cambiar el día que se estaba mostrando.
- Salir de un formulario sin guardar no pide confirmación.

## Casos límite

- **Sin medidas:** mensaje de RF-19. La pestaña **Peso** funciona igual.
- **Zona con una sola medida:** en la lista, sin cambios. En el detalle, el mensaje de RF-8 y su historial con una línea.
- **Sesión con campos vacíos:** solo se guardan los escritos. Con todos vacíos, RF-12.
- **Un campo no válido entre varios válidos:** no se guarda nada hasta corregirlo (RF-11), y lo escrito se conserva.
- **Sustituir solo parte de una sesión:** se confirma una vez para todas las zonas afectadas (RF-14). Las demás se guardan igual.
- **Mover una medida a una fecha que ya tiene otra de su zona:** se pide confirmación y queda una sola.
- **Borrar la última medida de una zona** con su detalle abierto: RF-17.
- **Cambiar de unidad en Ajustes:** al volver, todo se ve en la nueva unidad. Los valores guardados no cambian.
- **Medida límite:** 5 y 300 cm son válidas. 4,9 cm, 300,1 cm, 0, un número negativo, un texto no numérico y más de 1 decimal no lo son.
- **Cambio de mes y de año, y cambio de hora:** no afectan a las fechas, que son locales y sin hora.

## Cambios en la spec 005

- RF-1 de la 005 (botón **Peso corporal** en Hoy) pasa a ser el botón **Cuerpo** de RF-1 de esta spec, y el título de la pantalla cambia igual.
- Todo lo demás de la spec 005 sigue igual dentro de la pestaña **Peso**.

## Fuera de alcance

- Zonas propias, o lados en el antebrazo y el gemelo.
- Objetivo por zona.
- Índices (cintura/cadera, cintura/altura) y porcentaje de grasa.
- Fotos de progreso.
- Comparar varias zonas en una misma gráfica.
- Recordatorios para medirse (v2).
- Exportar las medidas (v2).
- Enviar las medidas al coach de IA (spec 008).

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales, que se comprueban en el recorrido manual.
- Las reglas de dominio cubren los ejemplos de esta spec, con "hoy" fijado:
  - el orden de la lista y los cambios −0,7, −1,5 y +1;
  - el historial;
  - la sustitución parcial de una sesión;
  - 33 in → 83,82 cm y los límites.
- Hay una migración que conserva los datos de las specs 001–005, con su test.
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde, también los tests de la spec 005.
- Recorrido manual del autor en Android o iOS, en es, pt y en, y en cm e in:
  - instalar encima sin perder datos;
  - la pantalla **Cuerpo** con sus dos pestañas;
  - registrar una sesión;
  - sustituir parte de una sesión;
  - ver el detalle y la gráfica de una zona;
  - editar y borrar una medida.

## Dudas abiertas

- Ninguna. El autor debe revisar:
  - la lista de zonas y sus nombres, sobre todo en pt;
  - el rango válido (5–300 cm);
  - el nuevo nombre **Cuerpo** del botón y de la pantalla, que modifica RF-1 de la spec 005.
