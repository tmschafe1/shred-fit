-- Run this once in the Supabase SQL Editor (Project → SQL Editor → New query)
-- Creates the saved_profiles table used by Shred-Fit to persist each user's
-- ride profile and last recommendation, keyed to their auth user id.

create table if not exists public.saved_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  skill text,
  style text,
  height_in numeric,
  weight_lb numeric,
  boot_us numeric,
  gender text,
  max_price numeric,
  unit text,
  resort text,
  recommendation jsonb,
  updated_at timestamptz not null default now()
);

alter table public.saved_profiles enable row level security;

create policy "Users can view own profile"
  on public.saved_profiles for select
  using (auth.uid() = user_id);

create policy "Users can insert own profile"
  on public.saved_profiles for insert
  with check (auth.uid() = user_id);

create policy "Users can update own profile"
  on public.saved_profiles for update
  using (auth.uid() = user_id);
