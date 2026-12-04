# AGENTS.md -- GymCoach
**GymCoach** (paquete `gym_coach`) es una app Flutter para Android e iOS, de uso personal, para la rutina del gimnasio: crear la rutina semanal o mensual, registrar los días que voy, los ejercicios hechos con su peso y repeticiones, y seguir el peso corporal y las medidas. Un **coach de IA** sugiere rutinas y da recomendaciones a partir de mis datos. Principios innegociables en `docs/constitution.md`; visión en `docs/ESPECIFICACION.md`; requisitos en `specs/`.

## Stack y estructura
- Flutter (Dart `^3.13.7`) · `flutter_bloc` (un Cubit por pantalla) · `get_it` · `freezed` (modelos de dominio y estados) · `drift` (SQLite local, fuente de verdad de los datos) · `supabase_flutter` (**solo** Auth anónima y llamada a la Edge Function) · `intl` + `flutter_localizations` con ARB (es, pt y en) · rutas nombradas nativas.
- IA: Edge Function de Supabase `ai-coach` (TypeScript/Deno) en `supabase/functions/ai-coach/`. Proveedor principal **Claude** (`claude-opus-5-5`, SDK `@anthropic-ai/sdk`) y alternativo **Gemini**, detrás de una interfaz común. La clave de la IA vive solo en los secretos de Supabase.
- Capas: `lib/ui/<feature>/{view_model,widgets}` → `lib/domain/` (modelos, lógica pura, validaciones y resúmenes para la IA) → `lib/data/{repositories,services,model}`. DI en `lib/config/`, rutas en `lib/routing/`, ARB en `lib/l10n/`. Detalle por tema en `.claude/rules/`.

## Comandos
```bash
flutter pub get
dart run build_runner build   # tras cambiar tablas de drift o clases @freezed
flutter gen-l10n              # tras cambiar los .arb
dart format .
flutter analyze
flutter test
flutter run --dart-define-from-file=env.json   # URL y publishable key de Supabase (ver env.example.json)
# Edge Function (cuando exista):
supabase functions serve ai-coach --env-file supabase/functions/.env
deno test supabase/functions/
```

## Convenciones
- Commits semánticos en español: `feat(entrenamiento): registrar las series de un ejercicio`.

## Reglas de dominio / trampas conocidas
- **Unidades**: se guarda siempre en **kg** y **cm**; se convierte a lb e in solo al mostrar y al leer lo que escribe el usuario, según su preferencia. Las conversiones son funciones puras de `domain/` con tests.
- El día de un entrenamiento es la **fecha local** (`yyyy-MM-dd`), nunca UTC. "Hoy" llega por un reloj inyectable; nunca `DateTime.now()` en `domain/`.
- A la IA se le envían **resúmenes** calculados en `domain/` (tendencias, volumen, adherencia), no las tablas en bruto. Su respuesta es JSON con esquema y se valida antes de usarla.
- Las filas de drift llevan sufijo `Row` (`EjercicioRow`); los modelos de dominio no (`Ejercicio`).

## Forma de trabajar
- **Spec-Driven Development** (skill `sdd`, comandos `/sdd-*`): spec → clarificación → plan → tareas → implementación (**por bloques**, tests primero) → validación. No se pasa de fase sin aprobación. Las correcciones sin cambio de comportamiento se hacen directamente.
- **Implementación por bloques (experimento de este proyecto):** las tareas seguidas se implementan sin parar mientras ninguna necesite una prueba manual o una acción del autor. Se para al terminar la tarea con el punto de control `⏸`, si algo falla o si hay que desviarse del plan. Detalle en la skill `sdd`.
- Al terminar: resumen breve, cómo probarlo y decisiones que deba revisar el autor.

## Límites
- **Siempre:** respetar las capas; `getIt` solo en `config/` y en el router; el repositorio devuelve `Future<Result<T>>` (sin streams ni `watch()`); las vistas se recargan tras cada acción; textos de UI en los ARB.
- **Pregunta antes:** añadir dependencias, cambiar la arquitectura, modificar tablas de drift, cambiar el esquema o las políticas de Supabase, cambiar el modelo de IA o el esquema JSON del coach.
- **Nunca:** editar `*.g.dart`, `*.freezed.dart` ni `app_localizations*.dart` a mano; poner una clave de IA o la clave secreta de Supabase (`sb_secret_…` / `service_role`) en la app o en git; subir `env.json`; llamar a la IA real o a Supabase real en los tests; hacer commits sin que se pida.

## Verificación
- `dart format .` sin cambios, `flutter analyze` sin errores ni avisos y `flutter test` en verde (y `deno test` si cambia la Edge Function).
- Recorrido manual en un emulador, simulador o dispositivo (Android o iOS) en los puntos de control `⏸` de las tareas.

## Memoria
- Al empezar, lee `MEMORY.md`. Al terminar un bloque, actualízalo: estado, decisiones (con su porqué) y errores a evitar.
- Máximo ~50 líneas. Si algo se convierte en regla permanente, propón moverlo a `AGENTS.md`. Nunca datos sensibles.
