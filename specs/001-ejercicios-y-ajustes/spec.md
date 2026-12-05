# Spec 001 — Ejercicios y ajustes
Estado: implementada

## Contexto y objetivo

Para planificar la rutina (spec 002) y registrar entrenamientos (spec 003) hace falta un **catálogo de ejercicios** del que elegir. Esta spec define ese catálogo: unos 30 ejercicios básicos **predefinidos**, ordenados por grupo muscular y con su nombre en español, portugués e inglés, y los ejercicios **propios** que el usuario añade para cubrir lo que falte.

También define los **ajustes de unidades** (peso en kg o lb y medidas en cm o in), el **ajuste de idioma** (el del sistema o uno de los tres de la app) y las reglas de conversión y formato que usarán todas las specs siguientes (RC-4), y la **navegación principal** de la app, a la que las specs siguientes añadirán sus pestañas.

## Usuarios

- El autor, único usuario de la app, en el gimnasio (con prisa y con el móvil en la mano) o en casa preparando la rutina.

## Historias de usuario

- HU-1. Como usuario, quiero ver un catálogo de ejercicios agrupados por grupo muscular para elegir rápido los ejercicios de mi rutina.
- HU-2. Como usuario, quiero buscar un ejercicio por su nombre y filtrar por grupo muscular para encontrarlo sin recorrer toda la lista.
- HU-3. Como usuario, quiero crear, editar y borrar mis propios ejercicios para incluir los que no están en el catálogo.
- HU-4. Como usuario, quiero elegir si veo el peso en kg o en lb y las medidas en cm o en in para trabajar con las unidades de mi gimnasio y mi cinta métrica.

## Definiciones

- **Ejercicio predefinido**: viene con la app. Tiene un nombre en cada uno de los tres idiomas y se muestra en el idioma activo. No se puede editar ni borrar.
- **Ejercicio propio**: lo crea el usuario. Tiene un único nombre, el que escribió, que se muestra igual en cualquier idioma.
- **Grupo muscular**: uno de estos 8, en una lista fija: Pecho, Espalda, Hombros, Bíceps, Tríceps, Piernas, Glúteos y Abdomen. Cada ejercicio pertenece a exactamente uno.
- **Ejercicio en uso**: un ejercicio propio que aparece en una rutina o en un entrenamiento registrado. En esta spec todavía no hay rutinas ni entrenamientos, así que ninguno está en uso; la regla se aplica desde las specs 002 y 003.
- **Ejercicio archivado**: un ejercicio propio que el usuario quiso borrar cuando estaba en uso. Deja de salir en el catálogo y al elegir ejercicios, pero se conserva para que el historial siga mostrando su nombre.
- **Nombres equivalentes**: dos nombres son equivalentes si coinciden tras quitar los espacios de los extremos y sin distinguir mayúsculas de minúsculas ni letras con tilde o sin ella (`Remo Pájaro` ≡ `remo pajaro`).
- **Idioma activo**: el elegido en Ajustes (RF-36). Con **Idioma del sistema** (el valor por defecto), el del móvil si es español, portugués o inglés; en cualquier otro caso, inglés.

## Requisitos funcionales

### Navegación principal
- RF-1: EL SISTEMA muestra una barra de navegación inferior con dos pestañas, **Ejercicios** y **Ajustes**, y al abrirse muestra la pestaña Ejercicios.
- RF-2: CUANDO el usuario toca una pestaña, EL SISTEMA muestra su pantalla y marca esa pestaña como seleccionada.

### Catálogo
- RF-3: EL SISTEMA incluye los 35 ejercicios predefinidos de la tabla del anexo, con su grupo muscular y sus nombres en es, pt y en, disponibles desde el primer arranque y sin conexión.
- RF-4: EL SISTEMA muestra los ejercicios predefinidos con su nombre en el idioma activo y los propios con el nombre que escribió el usuario.
- RF-5: EL SISTEMA muestra el catálogo agrupado por grupo muscular, con los grupos en el orden de la definición (Pecho → Abdomen) y los ejercicios de cada grupo en orden alfabético del nombre mostrado según las reglas del idioma activo (sin distinguir mayúsculas ni tildes). Los grupos sin ejercicios visibles no se muestran.
- RF-6: EL SISTEMA marca cada ejercicio propio con la etiqueta **Propio**.
- RF-7: EL SISTEMA no muestra los ejercicios archivados en el catálogo.
- RF-8: CUANDO el usuario escribe en el buscador, EL SISTEMA muestra solo los ejercicios cuyo nombre mostrado contiene el texto escrito, sin distinguir mayúsculas ni tildes, en cualquier posición (`press` encuentra `Press de banca` y `Press militar`; `sentadilla` encuentra `Sentadilla`; `pajaro` encuentra `Pájaros`).
- RF-9: CUANDO el usuario elige un grupo muscular en el filtro, EL SISTEMA muestra solo los ejercicios de ese grupo; el filtro tiene la opción **Todos** (la inicial), que quita el filtro.
- RF-10: MIENTRAS hay texto en el buscador y un grupo elegido en el filtro, EL SISTEMA muestra solo los ejercicios que cumplen ambas condiciones.
- RF-11: SI la búsqueda o el filtro no dejan ningún ejercicio, ENTONCES EL SISTEMA muestra un mensaje que lo indica y sugiere cambiar la búsqueda o crear un ejercicio propio (RC-2).
- RF-12: CUANDO el usuario toca un ejercicio predefinido, EL SISTEMA no hace nada en esta versión (el detalle y el progreso por ejercicio llegan en la spec 007).

### Ejercicios propios
- RF-13: CUANDO el usuario toca el botón **Añadir ejercicio** del catálogo, EL SISTEMA abre el formulario de ejercicio vacío, con los campos **Nombre** y **Grupo muscular**, ambos obligatorios y sin valor inicial.
- RF-14: CUANDO el usuario toca un ejercicio propio en el catálogo, EL SISTEMA abre el formulario con su nombre y su grupo muscular para editarlos.
- RF-15: CUANDO el usuario guarda un formulario válido, EL SISTEMA guarda el ejercicio (con el nombre sin los espacios de los extremos), vuelve al catálogo y lo muestra actualizado.
- RF-16: SI el nombre está vacío o solo tiene espacios, ENTONCES EL SISTEMA no guarda y muestra junto al campo el error **"Escribe un nombre"**.
- RF-17: SI el nombre tiene más de 40 caracteres sin contar los espacios de los extremos, ENTONCES EL SISTEMA no guarda y muestra junto al campo el error **"Máximo 40 caracteres"**.
- RF-18: SI el nombre es equivalente al de otro ejercicio propio no archivado o al nombre de un predefinido en el idioma activo, ENTONCES EL SISTEMA no guarda y muestra junto al campo el error **"Ya existe un ejercicio con ese nombre"**. Al editar, el propio ejercicio no cuenta como repetido (se puede cambiar solo el grupo o solo las mayúsculas).
- RF-19: SI no se ha elegido grupo muscular, ENTONCES EL SISTEMA no guarda y muestra junto al campo el error **"Elige un grupo muscular"**.
- RF-20: CUANDO el usuario sale del formulario sin guardar (botón o gesto de volver), EL SISTEMA vuelve al catálogo sin cambios.
- RF-21: CUANDO el usuario toca **Borrar** en el formulario de un ejercicio propio, EL SISTEMA pide confirmación con el nombre del ejercicio antes de hacer nada (RC-5).
- RF-22: CUANDO el usuario confirma el borrado de un ejercicio propio que no está en uso, EL SISTEMA lo elimina, vuelve al catálogo y deja de mostrarlo.
- RF-23: CUANDO el usuario confirma el borrado de un ejercicio propio que está en uso, EL SISTEMA lo archiva en lugar de eliminarlo, vuelve al catálogo y deja de mostrarlo. El diálogo de confirmación avisa de que el ejercicio se conservará en el historial.
- RF-24: CUANDO el usuario cancela la confirmación, EL SISTEMA no borra ni archiva nada y sigue en el formulario.
- RF-25: EL SISTEMA no permite editar, borrar ni archivar ejercicios predefinidos.
- RF-26: SI falla el guardado o el borrado, ENTONCES EL SISTEMA muestra un mensaje de error comprensible y conserva lo que el usuario había escrito en el formulario (RC-1).

### Ajustes de unidades
- RF-27: EL SISTEMA muestra en la pestaña Ajustes dos opciones independientes: **Peso** (kg o lb) y **Medidas** (cm o in), con la opción actual marcada.
- RF-28: MIENTRAS el usuario no haya cambiado las unidades, EL SISTEMA usa kg y cm, sea cual sea el idioma activo.
- RF-29: CUANDO el usuario cambia una unidad, EL SISTEMA la aplica en el momento en toda la app y la conserva al cerrar y volver a abrir la app.
- RF-30: CUANDO el usuario cambia una unidad, EL SISTEMA no modifica ningún dato guardado: los pesos se guardan siempre en kg y las medidas en cm.

### Conversión y formato (reglas comunes que usarán las specs siguientes)
- RF-31: EL SISTEMA convierte con los factores exactos 1 lb = 0,45359237 kg y 1 in = 2,54 cm.
- RF-32: CUANDO el usuario introduce un peso o una medida, EL SISTEMA lo convierte a kg o cm y lo guarda redondeado a 2 decimales (`100 lb` → `45,36 kg`; `15 in` → `38,10 cm`; `80 kg` → `80,00 kg`).
- RF-33: EL SISTEMA muestra los pesos y las medidas en la unidad elegida, redondeados a 1 decimal y sin decimal si es cero, con el separador decimal del idioma activo (`45,36 kg` guardado → `100 lb` en lb, `45,4 kg` en kg; `38,10 cm` → `15 in`; en inglés, `22.5 kg`).
- RF-34: CUANDO el usuario introduce un número, EL SISTEMA acepta como separador decimal tanto la coma como el punto, con o sin espacios en los extremos (`22,5` y `22.5` → 22,5), y rechaza el texto que no sea un número no negativo con como máximo 2 decimales.
- RF-35: EL SISTEMA garantiza que un valor introducido en lb o in y guardado se vuelve a mostrar con el mismo valor en esa unidad (ida y vuelta sin cambiar el número mostrado) para valores de hasta 1 decimal entre 0 y 1000.

### Ajuste de idioma
- RF-36: EL SISTEMA muestra en la pestaña Ajustes una opción **Idioma** con cuatro valores: **Idioma del sistema**, **Español**, **Português** y **English**, con la opción actual marcada. Los tres idiomas se muestran siempre con su nombre en ese idioma; **Idioma del sistema** se muestra en el idioma activo.
- RF-37: MIENTRAS el usuario no haya elegido un idioma, o haya elegido **Idioma del sistema**, EL SISTEMA usa como idioma activo el del móvil si es español, portugués o inglés, y en cualquier otro caso inglés (como hasta ahora).
- RF-38: CUANDO el usuario elige un idioma, EL SISTEMA lo aplica en el momento en toda la app, sin reiniciarla (textos de la app y de Flutter, nombres y orden de los ejercicios predefinidos, formato de números y de fechas), y lo conserva al cerrar y volver a abrir la app. SI falla el guardado, ENTONCES muestra **"No se pudo guardar. Inténtalo de nuevo."** y sigue con el idioma anterior (RC-1).
- RF-39: CUANDO el usuario cambia el idioma, EL SISTEMA no modifica ningún dato guardado: los ejercicios propios conservan su nombre y las unidades, la rutina y el resto de datos no cambian.

## Requisitos no funcionales

- RNF-1: El catálogo, la búsqueda, el filtro, los ejercicios propios y los ajustes funcionan sin conexión.
- RNF-2: Los ejercicios propios y las unidades elegidas se conservan al cerrar la app, al reiniciar el móvil y al actualizar la app.
- RNF-3: La búsqueda y el filtro actualizan la lista en cada pulsación, sin botón de buscar.
- RNF-4: Las reglas de conversión, formato, validación del nombre, búsqueda y elección del idioma activo (RF-8, RF-16 a RF-19, RF-31 a RF-35, RF-37) tienen tests automáticos con los ejemplos de esta spec.
- RNF-5: Los nombres de los predefinidos, los grupos musculares y todos los textos de esta spec existen en los tres idiomas (RC-3).

## Textos de la interfaz

| Clave (orientativa) | es | pt | en |
| --- | --- | --- | --- |
| Pestaña catálogo | Ejercicios | Exercícios | Exercises |
| Pestaña ajustes | Ajustes | Ajustes | Settings |
| Buscador | Buscar ejercicio | Buscar exercício | Search exercise |
| Filtro: todos | Todos | Todos | All |
| Etiqueta propio | Propio | Próprio | Custom |
| Botón añadir | Añadir ejercicio | Adicionar exercício | Add exercise |
| Título crear | Nuevo ejercicio | Novo exercício | New exercise |
| Título editar | Editar ejercicio | Editar exercício | Edit exercise |
| Campo nombre | Nombre | Nome | Name |
| Campo grupo | Grupo muscular | Grupo muscular | Muscle group |
| Guardar / Borrar / Cancelar | Guardar / Borrar / Cancelar | Salvar / Excluir / Cancelar | Save / Delete / Cancel |
| Error nombre vacío | Escribe un nombre | Digite um nome | Enter a name |
| Error longitud | Máximo 40 caracteres | Máximo de 40 caracteres | 40 characters max |
| Error repetido | Ya existe un ejercicio con ese nombre | Já existe um exercício com esse nome | An exercise with that name already exists |
| Error grupo | Elige un grupo muscular | Escolha um grupo muscular | Choose a muscle group |
| Confirmar borrado | ¿Borrar «{nombre}»? | Excluir "{nombre}"? | Delete "{nombre}"? |
| Aviso en uso | Se usa en tu rutina o historial: dejará de aparecer en el catálogo, pero se conservará en el historial. | É usado na sua rotina ou histórico: deixará de aparecer no catálogo, mas será mantido no histórico. | It's used in your routine or history: it will no longer appear in the catalog, but it will be kept in your history. |
| Sin resultados | No hay ejercicios que coincidan. Cambia la búsqueda o añade uno propio. | Nenhum exercício encontrado. Altere a busca ou adicione um próprio. | No matching exercises. Change your search or add your own. |
| Error al guardar | No se pudo guardar. Inténtalo de nuevo. | Não foi possível salvar. Tente novamente. | Couldn't save. Please try again. |
| Error al borrar | No se pudo borrar. Inténtalo de nuevo. | Não foi possível excluir. Tente novamente. | Couldn't delete. Please try again. |
| Ajuste peso | Peso | Peso | Weight |
| Ajuste medidas | Medidas | Medidas | Measurements |
| Ajuste idioma | Idioma | Idioma | Language |
| Idioma del sistema | Idioma del sistema | Idioma do sistema | System language |
| Idiomas | Español / Português / English | Español / Português / English | Español / Português / English |
| Grupos | Pecho, Espalda, Hombros, Bíceps, Tríceps, Piernas, Glúteos, Abdomen | Peito, Costas, Ombros, Bíceps, Tríceps, Pernas, Glúteos, Abdômen | Chest, Back, Shoulders, Biceps, Triceps, Legs, Glutes, Abs |

## Navegación

- **Entrada**: al abrir la app se muestra la pestaña **Ejercicios**. La barra inferior tiene **Ejercicios** y **Ajustes**; las specs siguientes añadirán sus pestañas (Hoy, Rutina, Progreso…) y podrán cambiar cuál se abre al inicio.
- **Ejercicios** → botón **Añadir ejercicio** → formulario nuevo → **Guardar** o volver → Ejercicios.
- **Ejercicios** → tocar un ejercicio propio → formulario de edición → **Guardar**, **Borrar** (con confirmación) o volver → Ejercicios.
- **Ejercicios** → tocar un predefinido → sin acción en esta versión.
- **Ajustes** → elegir unidades e idioma; no hay otras pantallas.
- El formulario se abre por encima de la barra inferior y no la muestra.

## Casos límite

- **Cambio del idioma activo** (desde Ajustes, o del móvil con **Idioma del sistema**): los predefinidos pasan a mostrarse en el nuevo idioma y se reordenan; los propios mantienen su nombre. Si un nombre propio coincide con el de un predefinido en el nuevo idioma, ambos se muestran (el propio con la etiqueta **Propio**); la regla de RF-18 solo se aplica al guardar.
- **Nombre con espacios**: `"  Remo T  "` se guarda como `"Remo T"`; los espacios interiores se conservan tal cual.
- **Nombre de 40 caracteres exactos**: válido. Con 41: error RF-17.
- **Emojis o caracteres no latinos en el nombre**: se aceptan; cada carácter visible cuenta como uno.
- **Nombre igual a uno archivado**: se permite crear el nuevo ejercicio (los archivados no cuentan en RF-18).
- **Búsqueda solo con espacios**: se trata como búsqueda vacía (se muestran todos).
- **Búsqueda que coincide en un idioma no activo** (`bench` con el móvil en español): no encuentra nada; solo se busca en el nombre mostrado.
- **Peso 0** (ejercicios con peso corporal en specs siguientes): válido; se muestra `0 kg` / `0 lb`.
- **Número negativo, con más de 2 decimales o con texto** (`-5`, `22,555`, `20kg`): rechazado por RF-34.
- **Varias comas o puntos** (`1.000,5`): rechazado; no se aceptan separadores de miles.
- **Idioma elegido distinto del del móvil** (Español con el móvil en inglés): toda la app sale en español, incluidos el selector de fecha y los textos de Flutter; cambiar el idioma del móvil no la afecta.
- **Idioma del sistema con el móvil en un idioma no soportado** (p. ej. francés): la app sale en inglés (RF-37).
- **Volver a Idioma del sistema**: la app pasa al momento al idioma del móvil (o al inglés).
- **Búsqueda escrita al cambiar de idioma**: se conserva el texto y el filtro, y se aplica a los nombres en el nuevo idioma.

## Fuera de alcance

- Detalle, historial o progreso de un ejercicio (spec 007).
- Ocultar, renombrar o borrar ejercicios predefinidos.
- Ver o recuperar ejercicios archivados.
- Imágenes, vídeos, descripciones, material o músculos secundarios de los ejercicios.
- Otros idiomas aparte de español, portugués e inglés.
- Un idioma distinto para partes de la app (p. ej. solo para el coach de IA): el idioma elegido se aplica a todo.
- Otros ajustes (objetivo del usuario: spec 008; tema claro/oscuro: spec 009).
- Diseño visual definitivo: colores, tipografía e icono (spec 009); aquí basta el tema por defecto.
- Campos para introducir pesos o medidas: llegan en las specs 002, 003, 005 y 006, que aplicarán las reglas RF-31 a RF-35.

## Criterios de finalización

- Todos los RF tienen al menos un test automático que pasa, salvo los puramente visuales (RF-1, RF-2, RF-27), que se comprueban en el recorrido manual.
- `dart format .` sin cambios, `flutter analyze` sin avisos y `flutter test` en verde.
- Recorrido manual del autor en Android o iOS: el catálogo se ve en es, pt y en; la búsqueda y el filtro funcionan; se crea, edita y borra un ejercicio propio, con cada error de validación; el cambio de unidades se conserva tras cerrar la app; el idioma elegido en Ajustes se aplica al momento en las tres opciones y en Idioma del sistema, y se conserva tras cerrar la app.

## Dudas abiertas

- Ninguna. El autor debe revisar la tabla del anexo (selección de ejercicios y traducciones) y los textos de la interfaz antes de aprobar.

## Anexo — Catálogo predefinido (35 ejercicios)

| Grupo | es | pt | en |
| --- | --- | --- | --- |
| Pecho | Press de banca | Supino reto | Bench press |
| Pecho | Press inclinado con mancuernas | Supino inclinado com halteres | Incline dumbbell press |
| Pecho | Aperturas con mancuernas | Crucifixo com halteres | Dumbbell fly |
| Pecho | Fondos en paralelas | Mergulho nas paralelas | Dips |
| Pecho | Flexiones | Flexão de braços | Push-up |
| Espalda | Dominadas | Barra fixa | Pull-up |
| Espalda | Jalón al pecho | Puxada frontal | Lat pulldown |
| Espalda | Remo con barra | Remada curvada com barra | Barbell row |
| Espalda | Remo con mancuerna | Remada unilateral com halter | One-arm dumbbell row |
| Espalda | Remo en polea baja | Remada baixa | Seated cable row |
| Hombros | Press militar | Desenvolvimento militar | Overhead press |
| Hombros | Elevaciones laterales | Elevação lateral | Lateral raise |
| Hombros | Elevaciones frontales | Elevação frontal | Front raise |
| Hombros | Pájaros | Crucifixo invertido | Rear delt fly |
| Bíceps | Curl con barra | Rosca direta | Barbell curl |
| Bíceps | Curl con mancuernas | Rosca alternada | Dumbbell curl |
| Bíceps | Curl martillo | Rosca martelo | Hammer curl |
| Tríceps | Extensión de tríceps en polea | Tríceps na polia | Triceps pushdown |
| Tríceps | Press francés | Tríceps testa | Skull crusher |
| Tríceps | Extensión de tríceps sobre la cabeza | Tríceps francês | Overhead triceps extension |
| Piernas | Sentadilla | Agachamento livre | Back squat |
| Piernas | Prensa de piernas | Leg press | Leg press |
| Piernas | Peso muerto | Levantamento terra | Deadlift |
| Piernas | Extensión de cuádriceps | Cadeira extensora | Leg extension |
| Piernas | Curl femoral | Mesa flexora | Leg curl |
| Piernas | Zancadas | Afundo | Lunge |
| Piernas | Elevación de talones de pie | Panturrilha em pé | Standing calf raise |
| Glúteos | Hip thrust | Elevação pélvica | Hip thrust |
| Glúteos | Peso muerto rumano | Levantamento terra romeno | Romanian deadlift |
| Glúteos | Patada de glúteo en polea | Coice na polia | Cable glute kickback |
| Glúteos | Abducción de cadera en máquina | Cadeira abdutora | Hip abduction machine |
| Abdomen | Plancha | Prancha | Plank |
| Abdomen | Crunch abdominal | Abdominal supra | Crunch |
| Abdomen | Elevación de piernas colgado | Elevação de pernas na barra | Hanging leg raise |
| Abdomen | Rueda abdominal | Roda abdominal | Ab wheel rollout |
