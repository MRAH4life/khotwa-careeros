# Supabase backend scaffold

**Status: code scaffold only. This backend is not deployed and the website does not call it yet.**

The first endpoint generates one application kit. It requires a valid Supabase user session, applies a per-user daily quota, sends input to the model provider without storing it, and rejects outputs with unknown evidence references.

## Deploy after the pilot

1. Create a Supabase project and configure Auth for invited pilot users.
2. Apply the database migration in `migrations/`.
3. Set Edge Function secrets in the Supabase Dashboard. Never commit or paste secrets into chat:
   - `OPENAI_API_KEY`
   - `OPENAI_MODEL`
   - `ALLOWED_ORIGINS=https://houssammrah2-cell.github.io`
   - `AI_DAILY_LIMIT=10`
   - Optional `OPENAI_API_BASE_URL` (defaults to the OpenAI API)
   - Confirm the project exposes `SUPABASE_URL`, a publishable/anon key, and a secret/service-role key to Edge Functions.
4. Deploy with the Supabase CLI:
   - `supabase login`
   - `supabase link --project-ref YOUR_PROJECT_REF`
   - `supabase db push`
   - `supabase functions deploy generate-application-kit`
5. Add a sign-in or invited-pilot session flow to the frontend and call the function with the user's Supabase access token.
6. Review generated outputs with real candidate examples before enabling the feature for customers.

The browser currently has no account flow, so the endpoint will reject unauthenticated calls. Keep it that way until the frontend session flow and the Supabase secrets are configured. The model credential stays server-side. The usage table stores only the user's account ID, UTC date, and request count; it does not store job descriptions or candidate text. Failed attempts consume a quota slot to limit repeated provider calls.

## Local configuration

`config.toml` requires JWT verification at the Supabase gateway. The function also checks the session with Supabase Auth before applying the quota. The published website origin is used as the default CORS origin; set `ALLOWED_ORIGINS` explicitly if adding a staging domain.
