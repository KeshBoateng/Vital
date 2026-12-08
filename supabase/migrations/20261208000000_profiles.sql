-- Ticket 2: first table. One profile per signed-up professional.
-- RLS is on from day one: a table without it is readable by anyone
-- holding the public key. Admin access arrives in ticket 4.

create type public.cadre as enum (
  'doctor',
  'dentist',
  'nurse',
  'midwife',
  'community_health_nurse',
  'physician_assistant',
  'pharmacist'
);

create type public.verification_status as enum (
  'draft',
  'submitted',
  'verified',
  'rejected',
  'pending_licence'
);

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text,
  phone text,
  cadre public.cadre,
  city text,
  status public.verification_status not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- A professional can read and edit only their own profile.
create policy "profiles: owner can read"
  on public.profiles for select
  to authenticated
  using ((select auth.uid()) = id);

create policy "profiles: owner can update"
  on public.profiles for update
  to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

-- Status changes (submitted -> verified etc.) must not be self-service.
-- Only admins and server code may change status; enforced by this trigger.
create or replace function public.prevent_self_status_change()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  if new.status is distinct from old.status
     and (select auth.role()) = 'authenticated' then
    -- Allowed self-service move: draft -> submitted, or rejected -> submitted.
    if not (old.status in ('draft', 'rejected') and new.status = 'submitted') then
      raise exception 'status change % -> % is not allowed', old.status, new.status;
    end if;
  end if;
  new.updated_at := now();
  return new;
end;
$$;

create trigger profiles_status_guard
  before update on public.profiles
  for each row execute function public.prevent_self_status_change();

-- Create an empty profile row automatically when someone signs up.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id) values (new.id);
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
