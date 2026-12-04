---
description: SDD · Genera el plan técnico de una spec aprobada
argument-hint: <NNN-nombre>
disable-model-invocation: true
---

Lee docs/constitution.md, AGENTS.md, MEMORY.md y specs/$0/spec.md, y el código relacionado. Usa la skill sdd.
NO escribas código.

Si la spec no está en "Estado: aprobada" o tiene dudas abiertas, para y avísame.

Genera specs/$0/plan.md con "Estado: borrador" y: qué parte de la spec ya existe en el código,
archivos que se crean o modifican y la responsabilidad de cada uno (capas ui → domain → data),
funciones puras de lógica y validaciones en lib/domain/ (con "hoy" como parámetro), algoritmo
en pseudocódigo, cómo se pinta en la interfaz (pantalla, Cubit y estado, ruta, navegación y DI),
textos nuevos en los ARB (es, pt y en), cambios en tablas de drift (schemaVersion y migración),
cambios en Supabase o en la Edge Function (esquema JSON, prompts, secretos) si los hay,
tests que se escribirán primero (unidad, repositorio con BD en memoria, Cubit, widget, deno test), decisiones técnicas
justificadas (con su alternativa descartada) y estrategia de verificación (qué cubren los tests
y qué debe probar el autor a mano: de ahí saldrán los puntos de control ⏸ de las tareas).

Todo debe respetar la constitución y cubrir todos los RF y los requisitos comunes. Marca qué RF
cubre cada parte. Si el plan necesita una dependencia nueva, márcalo como decisión del autor.
Muéstrame el plan y espera. Si te digo que lo apruebo, cambia su estado a "aprobada".
