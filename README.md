# GymCoach

App Flutter (Android e iOS) de uso personal para la rutina del gimnasio: rutina semanal o mensual, registro de entrenamientos (ejercicios, series, peso y repeticiones), asistencia, peso corporal y medidas. Un coach de IA (Claude, vía una Edge Function de Supabase) sugiere rutinas y da recomendaciones a partir de los datos. Interfaz en español, portugués e inglés; kg/lb y cm/in.

- Visión y requisitos comunes: `docs/ESPECIFICACION.md`
- Principios: `docs/constitution.md`
- Specs (SDD, implementación por bloques): `specs/` · experimento en `docs/experimento-bloques.md`
- Instrucciones para agentes: `AGENTS.md`

## Ejecutar

1. Copiar `env.example.json` a `env.json` y rellenar la URL y la publishable key de Supabase (solo hacen falta para el coach de IA).
2. `flutter pub get`
3. `flutter run --dart-define-from-file=env.json`
