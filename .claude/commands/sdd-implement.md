---
description: SDD · Implementa el siguiente BLOQUE de tareas hasta el próximo punto de control ⏸ (uso - /sdd-implement 001-ejercicios-y-ajustes [Tn])
argument-hint: <NNN-nombre> [Tn]
disable-model-invocation: true
---

Si specs/$0/tasks.md no está en "Estado: aprobada", para y avísame.

Sigue specs/$0/plan.md, docs/constitution.md, AGENTS.md y la skill sdd (sección "Implementación por bloques").

- Si me das una tarea ($1), implementa SOLO esa tarea y para.
- Si no, implementa el **bloque siguiente**: desde la primera tarea pendiente de specs/$0/tasks.md hasta la
  primera tarea con "⏸ Punto de control (autor)", incluida. No te pares entre tareas del bloque.

Para cada tarea, en orden:
1. Escribe primero sus tests y ejecuta `flutter test`: deben fallar (rojo).
2. Escribe el código hasta que pasen (verde). Si necesitas desviarte del plan, para y pregúntame.
3. Si cambian tablas de drift: sube schemaVersion, escribe la migración que conserve los datos y
   ejecuta `dart run build_runner build`. Si cambian clases @freezed, `build_runner`; si cambian los .arb, `flutter gen-l10n`.
4. Si cambia supabase/ (Edge Function, migraciones, secretos): `deno test` en verde y dime cómo aplicarlo (no lo apliques tú).
5. Ejecuta `dart format .`, `flutter analyze` y `flutter test` (sin errores ni avisos, todo en verde).
6. Marca la tarea como hecha en tasks.md y continúa con la siguiente del bloque.

Para antes del ⏸ si un test no pasa, hay avisos que no sabes resolver, falta una decisión, hay que
desviarse del plan o hace falta algo de "Pregunta antes" (AGENTS.md). Explícame por qué.

Al terminar el bloque (o al parar):
- Actualiza MEMORY.md y añade una fila a docs/experimento-bloques.md.
- Dame: tareas hechas y RF que cubren, resultado de format/analyze/test (n.º de tests), decisiones que
  deba revisar y los pasos exactos del punto de control con el resultado esperado.

Después PÁRATE. No empieces el siguiente bloque hasta que confirme el punto de control.
