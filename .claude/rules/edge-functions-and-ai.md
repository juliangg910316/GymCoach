---
description: Edge Function ai-coach (Supabase, TypeScript/Deno) y uso de la IA.
globs: ["supabase/functions/**", "lib/data/services/coach*", "lib/data/model/**", "lib/domain/resumen_coach*"]
paths:
  - "supabase/functions/**"
  - "lib/data/services/coach*"
  - "lib/data/model/**"
  - "lib/domain/resumen_coach*"
---

# Edge Function `ai-coach` e IA

## Objetivo

- Un único punto de contacto con la IA: `supabase/functions/ai-coach/`. La app nunca llama a Claude ni a Gemini directamente.
- Respuestas fiables: JSON con esquema, validado en la función y otra vez en la app.

## Reglas

- **Secretos**: `ANTHROPIC_API_KEY` y `GEMINI_API_KEY` solo en los secretos de Supabase (`supabase secrets set …`) y, en local, en `supabase/functions/.env` (ignorado por git). Nunca en `env.json`, en el código ni en logs.
- **Autenticación**: la función exige el JWT de la sesión anónima de Supabase (verificación JWT activada). Sin sesión → 401.
- **Proveedores**: interfaz común `ProveedorIA` con `sugerirRutina(entrada)` y `recomendar(entrada)`; implementaciones `claude.ts` y `gemini.ts`; se elige con la variable `AI_PROVIDER` (por defecto `claude`). Mismo prompt y mismo esquema para los dos.
- **Claude**: SDK oficial `@anthropic-ai/sdk`, modelo `claude-opus-5-5`, salida estructurada con `output_config.format` (esquema JSON), `effort` explícito (`medium` por defecto, `high` en análisis largos) y comprobar `stop_reason` (`refusal`, `max_tokens`) antes de leer el contenido. Antes de escribir o cambiar esta parte, usar la skill `claude-api`: nada de memoria.
- **Entrada**: el resumen calculado en `lib/domain/` (objetivo, periodo, tendencia de peso, volumen por grupo, adherencia, récords, medidas) + código de idioma + unidades preferidas. La función valida la entrada y rechaza lo que no cumpla el esquema (400).
- **Salida**: el esquema JSON de la rutina sugerida coincide con el modelo de rutina de la app; se versiona (`version`) y cualquier cambio es un `⏸` de riesgo en las tareas.
- **Prompts**: en archivos propios (`prompts.ts`), en español; piden responder en el idioma recibido, en las unidades recibidas, con prudencia (no es consejo médico) y sin inventar datos que no estén en el resumen.
- **Errores**: respuestas con `{ error: { codigo, mensaje } }` y códigos estables (`sin_sesion`, `entrada_no_valida`, `ia_rechazo`, `ia_no_disponible`, `respuesta_no_valida`); la app los traduce con los ARB.
- **Tests**: `deno test` con un `ProveedorIA` falso; nunca la IA real en los tests. Las pruebas con la IA real las hace el autor en un punto de control.

## Anti-patrones

- Llamar a la API de la IA desde Flutter o guardar una clave en la app.
- Mandar la base de datos o filas en bruto en lugar del resumen.
- Parsear texto libre de la IA con expresiones regulares en vez de usar salida estructurada.
- Cambiar el modelo o el esquema sin pasar por la spec y el plan.

## Checklist

- [ ] Ningún secreto en git (`git grep -n "sk-ant\|AIza"` vacío).
- [ ] Entrada y salida validadas contra su esquema.
- [ ] `deno test` en verde con el proveedor falso.
