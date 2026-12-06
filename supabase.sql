-- Run this in Supabase > SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.friends (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  nickname text,
  photo_url text,
  created_at timestamptz not null default now()
);
create table if not exists public.outings (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  outing_date date not null,
  place text,
  description text,
  photo_url text,
  created_at timestamptz not null default now()
);
create table if not exists public.outing_attendees (
  outing_id uuid not null references public.outings(id) on delete cascade,
  friend_id uuid not null references public.friends(id) on delete cascade,
  primary key (outing_id, friend_id)
);
alter table public.friends enable row level security;
alter table public.outings enable row level security;
alter table public.outing_attendees enable row level security;
-- Anyone can view the archive.
create policy "Public can view friends" on public.friends for select using (true);
create policy "Public can view outings" on public.outings for select using (true);
create policy "Public can view attendees" on public.outing_attendees for select using (true);
-- Only signed-in users can write. IMPORTANT: disable public sign-ups and create only your own admin user.
create policy "Authenticated admins manage friends" on public.friends for all to authenticated using (true) with check (true);
create policy "Authenticated admins manage outings" on public.outings for all to authenticated using (true) with check (true);
create policy "Authenticated admins manage attendees" on public.outing_attendees for all to authenticated using (true) with check (true);
