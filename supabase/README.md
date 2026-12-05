# Supabase backend

**Status: frontend integration is committed. AI generation remains inactive until a Supabase project and provider credentials are configured and the Edge Function is deployed.**

The website now contains passwordless email sign-in, a session-only browser session, and a call to the authenticated `generate-application-kit` Edge Function. The feature requires an actual job description (80+ characters) and one candidate-provided example. Those fields are sent only after the candidate asks to generate a kit. The output is a draft that must be reviewed.

## Configure the project

1. Create a Supabase project.
2. In Supabase Authentication → URL Configuration, set the Site URL and add this exact redirect URL:
   `https://houssammrah2-cell.github.io/khotwa-careeros/`
   Supabase passwordless sign-in only redirects to allowed URLs.
3. Copy the Supabase Project URL and publishable key into both `src/config.js` and `dist/config.js`: `supabaseUrl` and `supabasePublishableKey`. These are browser-visible public settings. An anon key is accepted in the publishable-key field if that is what the project dashboard provides.
4. Apply the quota migration and deploy the function:
   - `supabase login`
   - `supabase link --project-ref YOUR_PROJECT_REF`
   - `supabase db push`
   - `supabase functions deploy generate-application-kit`
5. In Supabase Edge Functions → Secrets, set:
   - `OPENAI_API_KEY` — provider secret; never put it in the repository or browser config
   - `OPENAI_MODEL=gpt-5.6-luna` — a cost-sensitive Responses API model with Structured Outputs support; if your API organization cannot access it, choose another Responses API model with Structured Outputs
   - `ALLOWED_ORIGINS=https://houssammrah2-cell.github.io`
   - `AI_DAILY_LIMIT=10` (optional; defaults to 10)
   The function reads Supabase's built-in project URL and API key maps, preferring the new publishable and secret key maps; it falls back to the legacy anon and service-role variables when needed. Secret keys are used only in the Edge Function.
6. Push the two public config files and deploy the static Pages site. Then confirm email delivery, the configured redirect, migration, function deployment, and provider billing/limits in the Supabase and provider dashboards.

## Security and data handling

- The browser config may contain only the project URL and publishable/anon key. Never add `OPENAI_API_KEY`, a Supabase secret key, or a service-role key there.
- Sign-in tokens are kept in the browser tab's `sessionStorage`; Supabase handles the email-link return flow.
- The Edge Function validates the user session, applies a per-user daily quota, calls the provider with `store: false`, checks evidence references, and does not persist job description or candidate text in the quota table. A new Supabase secret key is sent in the `apikey` header without treating it as a JWT.
- The function's `verify_jwt` gateway setting stays enabled. CORS defaults to the GitHub Pages origin; configure `ALLOWED_ORIGINS` if the site domain changes.
- Do not enable this for paid customers until email delivery, quota enforcement, data handling, and generated drafts have been reviewed with real pilot examples.
