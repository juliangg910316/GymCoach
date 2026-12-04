---
name: sdd
description: Úsala siempre que trabajes con Spec-Driven Development en este proyecto (docs/constitution.md o cualquier archivo dentro de specs/) - redactar, revisar o cambiar specs, planes y tareas, o implementar (por bloques) y validar tareas de una spec.
---

# Spec-Driven Development (SDD)

## Flujo
Constitución → Spec → Clarificación → Plan → Tareas → Implementación (por bloques) → Validación → Cambio.
- Nunca pases a la siguiente fase sin la aprobación explícita del usuario.
- La spec manda: si algo no está en la spec, no se implementa. Si falta una decisión, para y pregunta.
- Un cambio de requisitos se hace primero en la spec, luego en el plan y las tareas, y por último en el código.
- Cada spec vive en su carpeta: `specs/NNN-nombre/` con `spec.md`, `plan.md` y `tasks.md`.
- `docs/ESPECIFICACION.md` es la visión global del producto (decisiones, modelo de datos, coach de IA, alcance y **requisitos comunes**, que aplican a todas las specs). Los requisitos de cada funcionalidad viven solo en su spec: no los dupliques.
- Antes de planificar, revisa qué parte de la spec ya existe en el código: el plan parte de ahí, no lo rehace.
- Al terminar cada fase (y cada bloque de implementación), actualiza `MEMORY.md`.

## Estados
`spec.md`, `plan.md` y `tasks.md` empiezan con una línea `Estado:`.
- Al crearse o cambiar: `Estado: borrador`.
- **Cuando el usuario apruebe explícitamente** un archivo en la conversación, cambia su línea a `Estado: aprobada`. Nunca lo apruebes por tu cuenta.
- Una fase solo empieza si la anterior está `aprobada`: el plan exige la spec aprobada; las tareas, el plan aprobado; la implementación, las tareas aprobadas.
- Cuando la validación confirma que se cumple, la spec pasa a `implementada`.
- Si cambia la spec (`/sdd-change`), vuelve a `borrador`, y `plan.md` y `tasks.md` (si existen) también, hasta que se revisen.

## Plantilla de spec (spec.md)
```
# Spec NNN — <Nombre>
Estado: borrador | aprobada | implementada
## Contexto y objetivo
## Usuarios
## Historias de usuario
- HU-1. Como <rol>, quiero <acción> para <beneficio>.
## Definiciones (solo si hay términos que puedan interpretarse de varias formas)
## Requisitos funcionales
## Requisitos no funcionales
## Textos de la interfaz (es, pt y en, solo los que el autor deba revisar)
## Navegación (desde dónde se llega a esta funcionalidad y a dónde se puede ir)
## Casos límite
## Fuera de alcance
## Criterios de finalización
## Dudas abiertas
- [NECESITA ACLARACIÓN] <duda>
```
La spec describe el QUÉ y el POR QUÉ. Nada de stack, arquitectura ni nombres de archivos. Cada spec define su propia navegación.

## Requisitos en EARS (en español)
- RF-x: CUANDO <evento>, EL SISTEMA <respuesta>.
- RF-x: SI <condición no deseada>, ENTONCES EL SISTEMA <respuesta>.
- RF-x: MIENTRAS <estado>, EL SISTEMA <respuesta>.
- RF-x: EL SISTEMA <comportamiento permanente>.

Cada RF debe ser verificable: nada de "rápido", "sencillo" o "bonito" sin un criterio medible. En los ejemplos con pesos o medidas, indica la unidad y su valor guardado (`100 lb` → `45,36 kg`).

## Plan (plan.md)
`Estado: borrador` · Archivos y responsabilidades (respetando las capas de `AGENTS.md`: `ui` → `domain` → `data`) · Funciones puras en `lib/domain/` (con "hoy" como parámetro; también las validaciones) · Algoritmo en pseudocódigo · Interfaz (pantallas, Cubit y estado, ruta, navegación y registro en DI) · Textos nuevos en los ARB (es, pt y en) · Cambios en tablas de drift: `schemaVersion` y migración que conserve los datos · Cambios en Supabase o en la Edge Function (esquema JSON, prompts, secretos) si los hay · Tests que se escribirán (unidad, repositorio con BD en memoria, Cubit con fakes, widget, `deno test`) · Decisiones justificadas con su alternativa descartada · Estrategia de verificación, **incluidos los puntos en los que el autor debe probar a mano**. Indica qué RF cubre cada parte.

## Tareas (tasks.md)
```
Estado: borrador

## Bloque A — <qué queda funcionando al final del bloque>
- [ ] **T1. <Descripción>.** RF-x, RF-y
  - Tests: <qué tests se escriben primero>.
  - Hecho cuando: <comprobación automática verificable>.
- [ ] **T2. <Descripción>.** RF-z
  - Tests: …
  - Hecho cuando: …
  - ⏸ **Punto de control (autor):** <prueba manual o acción del autor, con los pasos exactos y el resultado esperado>. Por qué: <una frase>.

## Bloque B — …
```
- Máximo 20-30 min por tarea, en orden de dependencia. Si salen más de 10, propón dividir la spec.
- **Bloques:** un bloque es una secuencia de tareas que se implementan seguidas. Termina **solo** en una tarea con `⏸ Punto de control (autor)`. La última tarea de la spec siempre lleva uno.
- Pon un `⏸` únicamente cuando haga falta de verdad:
  - una **prueba manual** del autor (algo visible o interactivo en el móvil que los tests no cubren, o que conviene ver antes de construir encima);
  - una **acción del autor** (aplicar una migración o un secreto en Supabase, crear una clave, aprobar un texto o un diseño, elegir entre opciones);
  - un **riesgo** que conviene revisar antes de seguir (migración de tablas con datos, cambio del esquema JSON del coach).
- No pongas `⏸` solo porque una tarea sea grande o porque "es buen momento": si los tests lo cubren, el bloque sigue. Si una spec no necesita ninguna prueba intermedia, es un único bloque.

## Implementación por bloques (tests primero)
`/sdd-implement <spec>` implementa el **bloque siguiente** completo: desde la primera tarea pendiente hasta la primera tarea con `⏸` (incluida). Por cada tarea del bloque, en orden:
1. Escribe primero los tests de la tarea y ejecuta `flutter test`: deben fallar (rojo).
2. Escribe el código mínimo para que pasen (verde). Prohibido avanzar con tests en rojo.
3. Si cambian tablas de drift: sube `schemaVersion`, escribe la migración que conserve los datos y `dart run build_runner build`. Si cambian clases `@freezed`, `build_runner`. Si cambian los `.arb`, `flutter gen-l10n`.
4. Si cambia Supabase o la Edge Function: el cambio va en `supabase/`; `deno test` en verde; nunca apliques nada en el proyecto real (eso es una acción del autor, y por tanto un `⏸`).
5. `dart format .` → `flutter analyze` sin errores ni avisos → `flutter test` en verde.
6. Marca la tarea como hecha en `tasks.md` y **sigue con la siguiente del bloque sin esperar**.

**Para antes de tiempo** (y explica por qué) si:
- un test no pasa tras un intento razonable, o `flutter analyze` deja avisos que no sabes resolver;
- hay que desviarse del plan, falta una decisión o algo contradice la spec o la constitución;
- hace falta una dependencia nueva o tocar algo de la lista "Pregunta antes" de `AGENTS.md`.

**Al llegar al `⏸`** (o al parar antes): deja todo en verde, actualiza `MEMORY.md`, añade una fila a `docs/experimento-bloques.md` y entrega:
- tareas hechas en el bloque y RF cubiertos;
- resultado de `dart format`, `flutter analyze` y `flutter test` (número de tests);
- decisiones tomadas dentro del plan que el autor deba revisar;
- los **pasos exactos** del punto de control y el resultado esperado.

Después PARA: el siguiente bloque empieza solo cuando el autor confirme el punto de control. Si el autor encuentra un fallo, se corrige antes de seguir (si cambia el comportamiento, va primero a la spec).

`/sdd-implement <spec> <Tn>` implementa solo esa tarea (modo clásico, para repetir o depurar una tarea concreta).

Base de datos y servicios en los tests: drift con `NativeDatabase.memory()`; Supabase y la IA con fakes escritos a mano. Nunca Supabase ni la IA reales en un test.

## Validación
Recorre la spec RF por RF:
- Cada RF con su test: qué test lo cubre y si pasa.
- **Interfaz**: recorrido manual con los pasos exactos para que el autor lo ejecute y confirme, en un emulador, simulador o dispositivo Android o iOS (`flutter run --dart-define-from-file=env.json`). Incluye los tres idiomas y las dos unidades cuando la spec lo afecte. No repitas lo que el autor ya confirmó en los puntos de control: cítalos.
- Veredicto final: ¿la spec está cumplida?
