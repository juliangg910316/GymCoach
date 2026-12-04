---
description: SDD · Divide el plan en tareas pequeñas, agrupadas en bloques que terminan en un punto de control ⏸
argument-hint: <NNN-nombre>
disable-model-invocation: true
---

Si specs/$0/plan.md no está en "Estado: aprobada", para y avísame. No modifiques código.

A partir de specs/$0/spec.md y specs/$0/plan.md, genera specs/$0/tasks.md
con "Estado: borrador", siguiendo el formato de la skill sdd (sección "Tareas"):
- Tareas pequeñas (máx. 20-30 min cada una), en orden de dependencia, con checkboxes.
- Cada una con los RF que cubre, sus tests ("Tests:") y una línea "Hecho cuando:" verificable.
- Agrupadas en **bloques**. Un bloque termina solo en una tarea con "⏸ Punto de control (autor)":
  prueba manual del autor, acción del autor o riesgo que revisar. La última tarea siempre lleva uno.
  Ninguno más de los necesarios: si los tests lo cubren, el bloque sigue. Explica cada ⏸ en una frase.
- Intenta que no sean más de 10 tareas: si salen más, propón dividir la spec.

Muéstrame las tareas con un resumen de los bloques (tareas por bloque y por qué para cada ⏸) y espera.
Si te digo que las apruebo, cambia su estado a "aprobada".
