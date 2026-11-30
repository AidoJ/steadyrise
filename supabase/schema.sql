-- Get Boing: accounts and saved progress.
-- Run once in Supabase: SQL Editor -> New query -> paste all of this -> Run.
-- Safe to run again; it only creates what's missing.

-- One row per person: their settings and where they are in the program.
create table if not exists public.profiles (
  id          uuid primary key references auth.users (id) on delete cascade,
  level       text check (level in ('beginner', 'active')),
  intro_seen  boolean not null default false,
  current_day smallint check (current_day between 1 and 43),
  dismissed   jsonb not null default '{}'::jsonb,
  updated_at  timestamptz not null default now()
);

-- One row per completed day (session or easy day) per person.
create table if not exists public.day_logs (
  user_id       uuid not null references auth.users (id) on delete cascade,
  day           smallint not null check (day between 1 and 42),
  energy_before smallint check (energy_before between 1 and 5),
  energy_after  smallint check (energy_after between 1 and 5),
  walked        boolean,
  short_version boolean,
  minutes       smallint,
  updated_at    timestamptz not null default now(),
  primary key (user_id, day)
);

-- Row-level security: each person can only see and change their own rows.
alter table public.profiles enable row level security;
alter table public.day_logs enable row level security;

drop policy if exists "Own profile" on public.profiles;
create policy "Own profile" on public.profiles
  for all to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

drop policy if exists "Own day logs" on public.day_logs;
create policy "Own day logs" on public.day_logs
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
