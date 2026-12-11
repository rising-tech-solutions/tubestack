create table if not exists public.playlists (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null, subject text not null default 'Other',
 goal text not null default '', description text not null default '',
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.videos (
 id uuid primary key default gen_random_uuid(),
 playlist_id uuid not null references public.playlists(id) on delete cascade,
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null, url text not null, done boolean not null default false,
 sort_order integer not null default 0, created_at timestamptz not null default now()
);
create index if not exists playlists_user_id_idx on public.playlists(user_id);
create index if not exists videos_user_playlist_idx on public.videos(user_id,playlist_id);
alter table public.playlists enable row level security;
alter table public.videos enable row level security;
drop policy if exists "Users manage their own playlists" on public.playlists;
create policy "Users manage their own playlists" on public.playlists for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);
drop policy if exists "Users manage their own videos" on public.videos;
create policy "Users manage their own videos" on public.videos for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id and exists(select 1 from public.playlists p where p.id=playlist_id and p.user_id=auth.uid()));

GRANT SELECT, INSERT, UPDATE, DELETE ON public.playlists, public.videos TO authenticated;
