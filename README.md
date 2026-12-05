# Khotwa CareerOS

A buildless multilingual career-preparation prototype for young graduates in Morocco.

## Project files

- `src/index.html` is the editable application source.
- `dist/index.html` and `dist/media/` are the GitHub Pages output.
- `media/` contains the walkthrough video, poster, and caption tracks.
- `docs/` contains the candidate profile schema, product architecture, pilot test plan, and MVP/API contract.
- `supabase/` contains the backend scaffold and setup guide for an evidence-grounded application kit.

## Current status

The public site is hosted as a static GitHub Pages site. The tracker saves to browser local storage. The website now includes passwordless email sign-in and a caller for the authenticated AI generation function, but AI is not live until a Supabase project is configured, the function and quota migration are deployed, provider secrets are set, and the public project URL/key are added to `src/config.js` and `dist/config.js`.

Only the Supabase project URL and publishable/anon key belong in browser config. Never place the OpenAI API key, Supabase secret key, or service-role key in the website or repository. See [the backend setup guide](supabase/README.md). Checkout is not implemented.
