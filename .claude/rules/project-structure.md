---
description: Estructura de carpetas, nombres de archivo y dónde crear código nuevo.
globs: ["lib/**", "test/**", "supabase/**"]
paths:
  - "lib/**"
  - "test/**"
  - "supabase/**"
---

# Estructura del proyecto

## Objetivo

- Mantener la estructura descrita aquí (arquitectura oficial de Flutter).
- Que cualquier archivo nuevo tenga un sitio obvio.

## Reglas

- Árbol de `lib/`:
  - `main.dart`: arranque (l10n, `Supabase.initialize` cuando exista la spec del coach, DI, `runApp`) y `GymCoachApp`.
  - `config/`: `dependencies.dart` (get_it) y `env.dart` (lee `SUPABASE_URL` y `SUPABASE_PUBLISHABLE_KEY` con `String.fromEnvironment`).
  - `routing/`: `route_names.dart`, `app_router.dart`.
  - `l10n/`: `app_es.arb` (plantilla), `app_pt.arb` y `app_en.arb`.
  - `ui/core/themes/`: tema; `ui/core/ui/`: widgets compartidos entre features.
  - `ui/<feature>/view_model/` y `ui/<feature>/widgets/`.
  - `domain/models/`: modelos; `domain/`: lógica pura.
  - `data/repositories/`, `data/services/database/` (drift), `data/services/` (Supabase Auth y coach), `data/model/` (DTO del coach).
  - `utils/`: utilidades genéricas sin dependencias de feature (`result.dart`, `formatters.dart`).
- Fuera de `lib/`: `supabase/functions/ai-coach/` (Edge Function, TypeScript/Deno, con sus tests), `supabase/migrations/` (solo si algún día hay tablas en Postgres), `env.example.json` (plantilla sin secretos; `env.json` está en `.gitignore`).
- No hay carpetas `core/` ni `shared/` en la raíz de `lib/`: lo compartido de UI va en `ui/core/`.
- **Nombres de archivo** (`snake_case`):
  - Pantalla: `<feature>_screen.dart` (no `_page`).
  - View model: `<feature>_cubit.dart` + `<feature>_state.dart`.
  - Repositorio: `<entidad>_repository.dart` (contrato) + `<entidad>_repository_drift.dart` (o `_supabase`); servicio: `<nombre>_service.dart`; DTO: `<entidad>_dto.dart`.
  - Modelo: `<entidad>.dart` en singular (`ejercicio.dart`, `rutina.dart`, `serie.dart`).
  - Tablas drift: `lib/data/services/database/app_database.dart` (+ `tables/` si crece).
- **Features**: una carpeta por pantalla o flujo de la especificación (`home`, `ejercicios`, `rutina_form`, `entrenamiento`, `peso`, `medidas`, `progreso`, `coach`, `ajustes`).
- **Imports**: relativos dentro de `lib/`; `package:gym_coach/...` en `test/`.
- **Código generado**: `*.freezed.dart`, `*.g.dart` y `app_localizations*.dart`, generados con `build_runner` o `flutter gen-l10n`; excluidos del análisis.
- **Tests**: `test/` replica la ruta de `lib/` (`test/domain/unidades_test.dart`); fakes compartidos en `test/fakes/`.

## Ejemplos cortos

- Nueva pantalla de peso corporal:
  - `lib/ui/peso/view_model/peso_cubit.dart` + `peso_state.dart`
  - `lib/ui/peso/widgets/peso_screen.dart`
  - `RouteNames.peso` + caso en `AppRouter.onGenerateRoute` + `registerFactory<PesoCubit>`.
- Nueva regla: `lib/domain/tendencia_peso.dart` + `test/domain/tendencia_peso_test.dart`.

## Checklist

- [ ] Archivo en la capa y carpeta correctas.
- [ ] Nombre con el sufijo de su tipo (`_screen`, `_cubit`, `_state`, `_repository`, `_dto`).
- [ ] Ruta, Cubit y DI registrados si es una pantalla nueva.
- [ ] Test en la ruta espejo de `test/`.
