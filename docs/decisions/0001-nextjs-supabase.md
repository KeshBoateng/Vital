# 0001: Next.js + Supabase on Vercel

Date: 2026-12-08
Status: Accepted

## Decision

Build the MVP with Next.js (App Router, TypeScript, Tailwind) and use Supabase for
auth, Postgres and private file storage. Deploy on Vercel.

## Why

- Next.js is React with a Node server built in, so it keeps the original
  "React + Node" plan and the stack of the earlier patient prototype.
- With no CTO yet, writing our own auth and file permissions is the biggest
  security risk. Supabase gives us tested auth, Row Level Security and private
  storage buckets for licence scans and Ghana Card images.
- Everything is standard Postgres + SQL migrations in git, so a future CTO can
  read the whole data model in `supabase/migrations/` and move off Supabase later.

## Trade-offs

- Some lock-in to Supabase Auth and Storage APIs.
- Free tier pauses after a week of inactivity; upgrade before real users.
- Less hand-written Express. Server-only logic still lives in Route Handlers
  under `app/api/`.

## Scope reference

MVP scope: professional onboarding only (signup, credentials, profile,
availability, admin verification). See the scope doc linked in README.
