# Vital.

Ghana's healthcare marketplace, connecting licensed health professionals directly
to patients. This repo holds the web app MVP.

**Current slice:** professional onboarding (supply side first).
Scope doc: https://claude.ai/artifact/EvHhysxn6SZiJoEe9nHdsE

## Run it locally

1. Install Node.js 20 or newer.
2. `npm install`
3. Create a free project at https://supabase.com, then copy `.env.example` to
   `.env.local` and fill in the URL and publishable key
   (Project Settings > API).
4. In the Supabase dashboard, open SQL Editor and run each file in
   `supabase/migrations/` in order. (Or use the Supabase CLI:
   `npx supabase link` then `npx supabase db push`.)
5. `npm run dev` and open http://localhost:3000

## Layout

```
app/                  pages and route handlers
  (auth)/             login, signup              (ticket 3)
  pro/                professional onboarding    (tickets 5-8)
  admin/              verification queue         (tickets 9-10)
  api/                server-only Node routes
components/           shared UI (shadcn/ui)
lib/supabase/         Supabase clients
lib/validation/       zod schemas
supabase/migrations/  database schema, as SQL
docs/decisions/       why we chose what we chose
proxy.ts              refreshes the login session on each request
```

## Backlog

See the scope doc. Done: 1 (repo setup), 2 (Supabase wiring + `profiles`).
Next: 3 (signup, login, logout).
