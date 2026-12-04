# Constitución -- GymCoach
Estado: borrador (pendiente de aprobación del autor)

Principios innegociables. Si una spec, un plan o una tarea los contradice, gana la constitución. Cambiarla requiere la aprobación del autor.

1. **Stack mínimo.** Flutter + flutter_bloc + get_it + freezed + drift + supabase_flutter (solo Auth y Edge Functions) + intl/flutter_localizations. La IA solo se llama desde la Edge Function `ai-coach`. Ninguna dependencia nueva (gráficos, testing, etc.) sin aprobación del autor.
2. **La spec manda.** No se implementa comportamiento nuevo sin una spec aprobada (las correcciones y refactors que no cambian el comportamiento no la necesitan). Todo cambio va primero a la spec, luego al plan y al final al código. Cada RF se puede rastrear hasta el código y el test que lo cumplen.
3. **Lógica separada de la interfaz y de los datos.** Las reglas (conversión de unidades, volumen, récords, adherencia, tendencias, validaciones y el resumen para la IA) son funciones puras en `lib/domain/`, sin imports de Flutter, drift ni Supabase, y reciben "hoy" como parámetro. Los widgets y los Cubits no calculan reglas.
4. **Los datos del usuario son sagrados.** Viven en el dispositivo (drift) y se guardan en kg y cm. Nunca se borra nada sin confirmación. Todo cambio en las tablas incluye una migración que conserva los datos. A la IA solo se envía el resumen necesario, nunca la base de datos, y sus respuestas se validan contra un esquema antes de guardarse.
5. **Secretos fuera de la app.** Las claves de la IA viven solo en los secretos de Supabase; la app usa solo la publishable key. Ninguna clave entra en git.
6. **Tres idiomas para el usuario, español para el equipo.** La interfaz está en español, portugués e inglés (ARB, sin textos escritos en los widgets), y las respuestas de la IA llegan en el idioma activo. Documentación, comentarios y commits en español; nombres del dominio en español (`serie`, `pesoKg`) y términos técnicos en inglés (`repository`, `cubit`).
7. **Tests y verificación como puerta.** Tests primero: cada tarea empieza con sus tests en rojo. Nunca se llama a Supabase ni a la IA reales en los tests. No se da una tarea por terminada si `dart format .` deja cambios, si `flutter analyze` da errores o avisos, o si `flutter test` no está en verde.
