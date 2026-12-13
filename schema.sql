-- VARAD HUB: run in Supabase SQL Editor before starting the app.
create extension if not exists pgcrypto;
create table if not exists public.hub_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  area text not null check (area in ('personal','ca','film')),
  kind text not null,
  title text not null check (char_length(title) between 1 and 240),
  content jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists hub_items_user_area_updated on public.hub_items(user_id, area, updated_at desc);
create index if not exists hub_items_user_kind on public.hub_items(user_id, kind);
alter table public.hub_items enable row level security;
drop policy if exists "Users can read their own items" on public.hub_items;
create policy "Users can read their own items" on public.hub_items for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can create their own items" on public.hub_items;
create policy "Users can create their own items" on public.hub_items for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update their own items" on public.hub_items;
create policy "Users can update their own items" on public.hub_items for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete their own items" on public.hub_items;
create policy "Users can delete their own items" on public.hub_items for delete to authenticated using (auth.uid() = user_id);

-- Private file bucket. Files are stored under <auth.uid()>/<area>/...
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('hub-files', 'hub-files', false, 52428800, array['image/jpeg','image/png','image/webp','application/pdf'])
on conflict (id) do update set public=false, file_size_limit=52428800, allowed_mime_types=excluded.allowed_mime_types;
drop policy if exists "Users can upload their own hub files" on storage.objects;
create policy "Users can upload their own hub files" on storage.objects for insert to authenticated with check (bucket_id='hub-files' and (storage.foldername(name))[1]=auth.uid()::text);
drop policy if exists "Users can read their own hub files" on storage.objects;
create policy "Users can read their own hub files" on storage.objects for select to authenticated using (bucket_id='hub-files' and (storage.foldername(name))[1]=auth.uid()::text);
drop policy if exists "Users can update their own hub files" on storage.objects;
create policy "Users can update their own hub files" on storage.objects for update to authenticated using (bucket_id='hub-files' and (storage.foldername(name))[1]=auth.uid()::text) with check (bucket_id='hub-files' and (storage.foldername(name))[1]=auth.uid()::text);
drop policy if exists "Users can delete their own hub files" on storage.objects;
create policy "Users can delete their own hub files" on storage.objects for delete to authenticated using (bucket_id='hub-files' and (storage.foldername(name))[1]=auth.uid()::text);
