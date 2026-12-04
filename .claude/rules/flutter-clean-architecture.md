---
description: Capas, direcciones de dependencia y responsabilidades según la arquitectura oficial de Flutter.
globs: ["lib/**"]
paths:
  - "lib/**"
---

# Arquitectura por capas

## Objetivo

- Seguir la [guía oficial de arquitectura de Flutter](https://docs.flutter.dev/app-architecture/guide): `ui` → `domain` ← `data`.
- Mantener la lógica (unidades, volumen, récords, adherencia, tendencias, resumen para la IA) pura y testeable, aislada de Flutter, drift y Supabase.

## Estructura por feature

- **UI (presentation)**: `lib/ui/<feature>/widgets/` (pantallas) + `lib/ui/<feature>/view_model/` (Cubit + estado).
- **Domain**: `lib/domain/models/` (modelos `@freezed`) y lógica pura en `lib/domain/` (p. ej. `unidades.dart`, `volumen.dart`, `resumen_coach.dart`).
- **Data**: `lib/data/repositories/` (única puerta de la UI a los datos), `lib/data/services/database/` (tablas drift y migraciones), `lib/data/services/` (envoltorio de Supabase Auth y de la Edge Function `ai-coach`) y `lib/data/model/` (DTO con `fromJson`/`toJson` del JSON del coach).
- **Transversal**: `lib/config/` (DI y entorno), `lib/routing/`, `lib/utils/` (`Result<T>`, formatos), `lib/l10n/` (ARB), `lib/ui/core/` (tema y widgets compartidos).

## Direcciones de dependencia

- `ui` importa `domain` y `data/repositories`; **nunca** `data/services`, `data/model`, `package:drift` ni `package:supabase_flutter`.
- `data/repositories` importa `domain`, `data/services`, `data/model` y `utils`.
- `domain` no importa nada de `ui`, `data`, Flutter ni paquetes externos: solo `dart:`, `package:freezed_annotation` y `package:characters` (Dart puro, para contar caracteres visibles; aprobado en el plan de la spec 001, D-3).
- Las filas de drift (`*Row`) y los DTO del coach **solo existen en `data/`**: el repositorio los convierte a modelos de dominio.
- Los repositorios devuelven `Future<Result<T>>` en lecturas y escrituras; capturan los errores de drift, de red y de la función, y no lanzan excepciones hacia la UI. **Sin streams ni `watch()`**: las vistas se recargan después de cada acción.
- Repositorio con contrato abstracto + implementación (`_drift`, `_supabase`): hace falta el fake en los tests de Cubits y widgets.
- Casos de uso: no hay capa `use_cases`. La lógica va como funciones puras en `domain/`; crear `domain/use_cases/` solo si un flujo combina varios repositorios (p. ej. importar una rutina sugerida por la IA).

## Reglas de negocio que viven en capas concretas

- **Unidades**: dominio y base de datos solo en kg y cm (`double pesoKg`, `double valorCm`). La conversión a lb/in y desde lo que escribe el usuario son funciones puras de `domain/`; el formato, en `utils/formatters.dart`.
- El día de una sesión, un peso o una medida es una fecha local `yyyy-MM-dd` (texto o `DateTime` sin hora), calculada con el reloj inyectado. Nunca UTC.
- Volumen, récords, adherencia, tendencias y el **resumen para la IA** se calculan en `domain/`, no en SQL ni en el Cubit (salvo que un plan lo justifique por rendimiento).
- Las validaciones (peso ≥ 0, reps > 0, medida > 0, nombre de rutina no vacío) son funciones puras en `domain/`. El Cubit las llama y convierte el resultado en estado; el formulario solo pinta los errores.
- La respuesta del coach se valida (DTO → dominio) en `data/` antes de llegar a la UI; si no cumple el esquema es un `Result.error`.

## Anti-patrones

- Widgets o Cubits que usan la base de datos drift o `Supabase.instance.client` directamente.
- Guardar en lb o in, o convertir unidades dentro de un widget.
- Validaciones de negocio dentro del formulario (`validator:` con reglas propias) o del Cubit.
- Modelos de dominio con `fromJson` o con tipos de drift.
- Usar `DateTime.now()` dentro de lógica de dominio en vez de recibir "hoy" como parámetro.
- Enviar a la IA filas en bruto en vez del resumen de `domain/`.

## Checklist

- [ ] Ningún import de `data/services`, `data/model`, `drift` o `supabase_flutter` desde `lib/ui/`.
- [ ] `lib/domain/` sin imports de Flutter ni paquetes (salvo `freezed_annotation` y `characters`).
- [ ] Repositorio convierte filas/DTO → modelos y envuelve errores en `Result`.
- [ ] Nueva regla con su función pura en `domain/` y sus tests.
- [ ] Cambio de tablas = `schemaVersion` + migración que conserva los datos.
