# Experimento: implementación por bloques

**Hipótesis:** implementar seguidas las tareas que no necesitan una prueba manual del autor ahorra tiempo e interrupciones sin perder calidad, porque los tests primero, `flutter analyze` y las paradas por desvío detectan los problemas igual que antes.

**Regla:** `/sdd-implement <spec>` implementa desde la primera tarea pendiente hasta el siguiente `⏸ Punto de control (autor)`. Detalle en `.claude/skills/sdd/SKILL.md`.

**Qué mirar al final de cada spec**
- ¿Cuántas veces paró antes del `⏸` y por qué? (¿eran paradas útiles?)
- ¿Cuántos fallos encontró el autor en los puntos de control? ¿Se habrían detectado antes con una parada por tarea?
- ¿Hubo retrabajo por avanzar varias tareas sobre una decisión equivocada?
- Sensación del autor: ¿menos interrupciones? ¿el diff del bloque se revisa bien o es demasiado grande?

## Registro

| Fecha | Spec | Bloque | Tareas | ¿Paró antes del ⏸? (motivo) | Tests | Fallos en el punto de control | Notas |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-12-04 | 001 | A | T1–T8 (8) | No | 81 en verde; analyze sin avisos | 0 (confirmado por el autor) | Dos fallos de test corregidos dentro del bloque (espera del stream en el test del Cubit). Desvíos menores del plan, ver la entrega del bloque |
| 2026-12-04 | 001 | B | T9–T10 (2) | No | 107 en verde; analyze sin avisos | 0 (confirmado por el autor) | Un fallo de test resuelto dentro del bloque (`pageBack` no encuentra el botón de volver; se usa el botón atrás del sistema) |
| 2026-12-05 | 002 | A | T1–T7 (7) | No | 197 en verde; analyze sin avisos; APK debug compila | 0 (confirmado por el autor) | Fallos resueltos dentro del bloque: inferencia del genérico en un helper de test, lint `recursive_getters` con los CHECK de drift (pasados a `customConstraints`), dos tests mal planteados (borrar sin días, lista fuera de la pantalla de prueba). Desvíos menores del plan, ver la entrega |
| 2026-12-05 | 002 | B | T8–T10 (3) | No | 228 en verde; analyze sin avisos; APK debug compila | 1 (corregido y confirmado por el autor): la app se cerraba al mantener pulsado un ejercicio para reordenarlo (la fila arrastrada leía el Cubit desde el Overlay). Corregido con un test que arrastra | Dos fallos de test resueltos dentro del bloque (montar la app dos veces en un test; falta de `pump()` antes de volver con `PopScope`). Dos ayudas pequeñas no previstas en el plan (`nombreEjercicio`, `formatearPesoEditable`) |
| 2026-12-05 | 001 (cambio: idioma) | C | T11–T12 (2) | No | 244 en verde; analyze sin avisos; APK debug compila | 0 (confirmado por el autor) | Un aviso de import sin usar resuelto dentro del bloque (expectativa del test de migración sin actualizar). Sin desvíos del plan |
| 2026-12-05 | 003 | A | T1–T5 (5) | No | 294 en verde; analyze sin avisos; APK debug compila | 0 (confirmado por el autor) | Dos fallos resueltos dentro del bloque: un test de error de BD mal planteado (la tabla borrada no se llegaba a tocar) y un aviso `prefer_initializing_formals`. Sin desvíos del plan |
| 2026-12-05 | 003 | B | T6–T9 (4) | No | 330 en verde; analyze sin avisos; APK debug compila | 0 (confirmado por el autor) | Fallos resueltos dentro del bloque: `? [` leído como acceso nulo (paréntesis), dos tests de guardado en orden mal planteados (el fake lee el retraso al ejecutarse) y `scrollUntilVisible` ambiguo con varios desplazables. Desvío menor: `cambiarValores` (un método con peso y reps) en lugar de `cambiarPeso`/`cambiarReps` |
| 2026-12-05 | 004 | A | T1–T5 (5) | No | 373 en verde; analyze sin avisos; APK debug compila | 0 (confirmado por el autor) | Dos fallos resueltos dentro del bloque: la etiqueta de accesibilidad de un día futuro se fusionaba con el padre (`container: true`) y Reintentar perdía el mes pedido (el estado de error ahora lo guarda). Desvío menor: `DiaCalendario` (clase `@freezed`) en lugar de un record para cada celda |
| 2026-12-06 | 005 | A | T1–T7 (7) | No | 425 en verde; analyze sin avisos; APK debug compila | 1 (corregido y confirmado por el autor): el diálogo de editar peso se desbordaba 2 píxeles con el teclado abierto; ningún test simulaba el teclado. Corregido con `scrollable: true` y tests con el teclado subido | Fallos resueltos dentro del bloque: aviso `recursive_getters` del CHECK de drift (pasado a `customConstraints`), una fecha repetida en el eje de la gráfica y en la lista (test ajustado) y un formateador enrevesado (simplificado). Desvío menor: el error de rango recibe los números y la unidad aparte («Entre 20 y 300 kg», como en la spec) en lugar de los límites con unidad del plan |
| 2026-12-06 | 006 | A | T1–T9 (9) | No | 498 en verde; analyze sin avisos; APK debug compila | 0 (recorrido confirmado por el autor el 2026-12-07) | Fallos resueltos dentro del bloque, todos en tests: una BD cerrada se reabre sola (el test de error pasa a `DROP TABLE`), `pageBack` sin botón de volver (ruta de prueba con botón), el `SnackBar` duplicado por el `Scaffold` del formulario a pantalla completa y la confirmación de sustituir en un test en pulgadas. Desvíos menores: `SelectorPeriodo` y `confirmar` extraídos a `ui/core/ui/` (no estaban en el plan); el texto en inglés de la 005 «Body weight» pasa a «Body» por RF-1 |
| 2026-12-08 | 007 | A | T1–T6 (6) | No | 556 en verde; analyze sin avisos; APK debug compila | 0 (recorrido confirmado por el autor el 2026-12-08) | Sin tablas nuevas. Fallo resuelto dentro del bloque, en un test: «22 ene» aparecía dos veces (el eje de la gráfica también lo pinta) y el orden del historial pasa a comprobarse con las líneas de series. Desvíos menores: estado `conRecords` en Hoy para no mostrar distintivos si fallan las sesiones (RF-19; sin él, el día actual solo marcaría récords falsos); el icono del distintivo va con `Tooltip` + `Semantics(container: true)` |

## Conclusiones

*(Se rellena al terminar varias specs. Si funciona, proponer llevar la regla a la plantilla de los otros proyectos.)*
