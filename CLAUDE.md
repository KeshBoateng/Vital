# Vital.

Two-sided healthcare marketplace for Ghana. Current build slice: **professional
onboarding only** (signup, credential upload, profile, availability, admin
verification queue). No patient side, payments or AI triage in this slice.

@AGENTS.md

## Stack

- Next.js 16 App Router, TypeScript, Tailwind v4. Read `node_modules/next/dist/docs/`
  before using a Next.js API: v16 differs from older versions
  (e.g. `middleware.ts` is now `proxy.ts`).
- Supabase: auth, Postgres, private storage. Clients in `lib/supabase/`:
  `client.ts` (browser), `server.ts` (server), `proxy.ts` (session refresh).
- zod for validation (`lib/validation/`), shared by forms and server code.

## Commands

- `npm run dev`: local server at http://localhost:3000
- `npm run lint`
- `npm run build`

## Rules

- **Security lives in the database.** Every table has Row Level Security enabled
  in the migration that creates it. Never rely on hiding UI to protect data.
- **Schema changes are SQL migrations** in `supabase/migrations/`, timestamped,
  never edited after merge.
- **Secrets:** only `NEXT_PUBLIC_*` values may reach the browser. The service-role
  key is server-only and never committed. `.env.local` is git-ignored.
- **Personal data** (licence scans, Ghana Card) goes in private buckets only,
  accessed via short-lived signed URLs. Seed data is fake.
- **AI never diagnoses.** (Applies once triage is built.)
- One feature per PR, small enough for a Year 1 CS student to read and explain.
- Record decisions in `docs/decisions/NNNN-title.md`.
- Times are stored in UTC and shown in Africa/Accra.
