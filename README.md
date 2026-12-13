# VARAD HUB

A React + TypeScript + Vite personal workspace using Supabase Auth, Postgres, and private Storage.

## Requirements
- Node.js 20+
- A Supabase project

## Run locally
1. Create a Supabase project.
2. In **Project Settings → API**, copy the Project URL and anon/public key.
3. Copy `.env.example` to `.env` and set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.
4. In Supabase **SQL Editor**, run all of `supabase/schema.sql`.
5. In Supabase **Authentication → URL Configuration**, set your local Site URL to `http://localhost:5173` and add it to Redirect URLs.
6. For Google sign-in, configure the Google provider in **Authentication → Providers → Google** with OAuth client credentials from Google Cloud. Add the Supabase callback URL shown by Supabase to your Google OAuth redirect URIs.
7. Run:
   ```bash
   npm install
   npm run dev
   ```
8. Verify the production bundle with `npm run build`.

## Data model
All user content is stored in `public.hub_items` as typed records (`area`, `kind`, `title`, `content`). RLS policies scope every read/write/delete to `auth.uid()`. This makes the CA, Film, and Personal areas independent while allowing the overview to aggregate a user's own records. Files go to the private `hub-files` bucket beneath a user-ID prefix and are protected by Storage RLS.

## Current implementation scope
- Real Supabase email/password sign-up and sign-in, Google OAuth redirect, password reset email, session persistence, and logout.
- Shared typed CRUD layer for user-owned workspace records, search, file upload, and responsive navigation.
- Overview dashboard, recent records, task counters, and workspace shortcuts.
- CA Space, Film Studio, task, note, calendar, and file-library entry points backed by the same isolated record store.
- CA subject-specific workflows, screenplay/scene structured editors, moodboard galleries with signed private-file URLs, calendar interactions, and full analytics are extension points rather than complete workflows in this initial build. The weekly trend panel is intentionally labelled as a starter visualization and must be wired to recorded study-session rows before it is treated as real study analytics.

## Security notes
Never put a Supabase `service_role` key in this client app. Use only the anon/public key; rely on RLS. Configure production redirect URLs and OAuth provider credentials in Supabase before deploying.
