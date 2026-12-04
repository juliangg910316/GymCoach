# Configurar Supabase y las claves de IA

> Hace falta antes de la spec `008-coach-ia`. El resto de la app funciona sin esto.
> Todo lo de esta guía lo hace el autor: los agentes no aplican nada en el proyecto real.

## 1. Proyecto de Supabase

1. Crear un proyecto en https://supabase.com (plan gratuito). Región cercana.
2. **Authentication → Sign In / Providers**: activar **Anonymous sign-ins**.
3. **Project Settings → API Keys**: copiar la **Project URL** y la **publishable key** (`sb_publishable_…`) a `env.json` (ver `env.example.json`).
   - Nunca usar en la app la secret key (`sb_secret_…`) ni la antigua `service_role`.
4. Instalar la CLI: `brew install supabase/tap/supabase` y enlazar: `supabase login` → `supabase link --project-ref <ref>`.

## 2. Claves de IA (se pagan por uso, aparte de las suscripciones)

- **Claude**: https://platform.claude.com → API Keys → crear `gymcoach`. Añadir saldo y, recomendable, un límite de gasto mensual bajo.
- **Gemini** (para comparar): https://aistudio.google.com → Get API key.

## 3. Secretos de la Edge Function

En local, `supabase/functions/.env` (ignorado por git):

```
ANTHROPIC_API_KEY=sk-ant-...
GEMINI_API_KEY=...
AI_PROVIDER=claude
```

En el proyecto real:

```bash
supabase secrets set --env-file supabase/functions/.env
supabase functions deploy ai-coach
```

## 4. Comprobación

- `git grep -n "sk-ant\|AIza"` no devuelve nada.
- `env.json` no aparece en `git status`.
