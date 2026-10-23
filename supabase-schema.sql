-- OPTIONAL starter schema for Supabase. Review before production use.
-- This table stores only a preferred name. Auth passwords are managed by Supabase Auth, not this table.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  preferred_name text check (char_length(preferred_name) <= 100),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
-- Users can view only their own profile.
create policy "profile_select_own" on public.profiles for select to authenticated using (auth.uid() = id);
-- Users can insert only their own profile.
create policy "profile_insert_own" on public.profiles for insert to authenticated with check (auth.uid() = id);
-- Users can update only their own profile.
create policy "profile_update_own" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
-- Do not add public survey responses to this profile table. Keep identity and consultation responses separate.
-- Never enable public write access to private profile, identity or response tables.
