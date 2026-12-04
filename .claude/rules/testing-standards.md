---
description: Estándares de pruebas (tests primero).
globs: ["test/**", "integration_test/**", "supabase/functions/**"]
paths:
  - "test/**"
  - "integration_test/**"
  - "supabase/functions/**"
---

# Pruebas

## Objetivo

- **Tests primero** (constitución, principio 7): cada tarea empieza con sus tests en rojo y termina con `flutter test` en verde.
- Los tests son la red de seguridad de la **implementación por bloques**: lo que cubren no necesita un punto de control manual.
- Prioridad: lógica de `lib/domain/`, después repositorios y Cubits, y por último widgets.

## Reglas

- **Estructura**: `test/` replica `lib/` y cada archivo termina en `_test.dart`. Fakes compartidos en `test/fakes/`.
- **Dominio**: casos mínimos según el cálculo:
  - unidades: ida y vuelta kg ↔ lb y cm ↔ in sin perder precisión visible, 0, decimales con coma y con punto, texto no válido;
  - volumen y récords: sin series, peso 0 (peso corporal), varias series, empate de récord;
  - adherencia y fechas: semana sin planificar, día planificado sin sesión, cambio de mes y de año, cambio de hora;
  - resumen para la IA: periodo sin datos, un solo dato, periodo largo.
- **Repositorios drift**: con `AppDatabase(NativeDatabase.memory())`; se comprueba la conversión fila ↔ dominio, los errores convertidos en `Result.error` y las migraciones (`schemaVersion` anterior → nuevo con datos).
- **Coach**: el servicio que llama a la Edge Function se sustituye por un fake; se prueban respuestas válidas, JSON que no cumple el esquema, error de red y rechazo de la IA.
- **Cubits**: con un repositorio fake; se comprueba la secuencia de estados (`loading` → `ready`/`error`).
- **Widgets**: pantallas con un Cubit o repositorio fake, envueltas con los `localizationsDelegates` de la app; probar en `es` y al menos otro idioma los textos que dependan del idioma, y kg/lb cuando haya pesos.
- **Edge Function**: `deno test` con el proveedor de IA sustituido por un fake; se prueba la validación de la entrada, el esquema de salida y los errores.
- **Fakes antes que mocks**: implementaciones falsas escritas a mano; no añadir `mockito`, `mocktail` ni `bloc_test` sin aprobación del autor.
- **Tiempo**: fijar "hoy" inyectando el reloj, nunca depender de `DateTime.now()`.
- **Nunca** Supabase real, la IA real ni la red en un test. Nada de `Supabase.initialize` en `test/`.
- **Ejecución**: `flutter test`, o `flutter test <archivo>` / `--plain-name "<nombre>"` para uno solo.

## Anti-patrones

- Tests que dependen de la fecha real, de la red o del orden de ejecución.
- Usar `get_it` en tests en lugar de pasar dependencias por constructor (si un test de widget lo necesita, `getIt.reset()` en `tearDown`).
- Comparar textos formateados (`'82,5 kg'`) para probar un cálculo: se comparan los valores en kg/cm.
- Golden tests de pantallas que aún cambian.

## Checklist

- [ ] Los tests se escribieron antes que el código y fallaron primero.
- [ ] Reloj fijado, sin red y sin IA real.
- [ ] `flutter test` y `flutter analyze` en verde (y `deno test` si cambió la función).
