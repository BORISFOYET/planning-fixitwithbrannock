-- Table du planning YouTube, dans le projet Supabase "planning-createur" (migration yt_planning_brannock).
-- Réutilise le propriétaire unique (public.app_owner) et la fonction public.is_owner() du planning créateur.
create table public.yt_items (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  kind text not null check (kind in ('videos','inspirations','settings')),
  id text not null check (char_length(id) between 1 and 120),
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);
alter table public.yt_items enable row level security;
create policy "yt owner select" on public.yt_items for select to authenticated using (user_id = (select auth.uid()) and (select public.is_owner()));
create policy "yt owner insert" on public.yt_items for insert to authenticated with check (user_id = (select auth.uid()) and (select public.is_owner()));
create policy "yt owner update" on public.yt_items for update to authenticated using (user_id = (select auth.uid()) and (select public.is_owner())) with check (user_id = (select auth.uid()));
create policy "yt owner delete" on public.yt_items for delete to authenticated using (user_id = (select auth.uid()) and (select public.is_owner()));
-- Captures : bucket privé "captures" existant, dans le sous-dossier <user_id>/yt/.
