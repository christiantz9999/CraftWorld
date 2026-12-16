create table if not exists public.worlds (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null default 'Meu mundo',
  mode text not null check (mode in ('creative', 'survival')),
  seed bigint,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  unique (user_id, name, mode)
);
alter table public.worlds enable row level security;
drop policy if exists "Usuário vê os próprios mundos" on public.worlds;
create policy "Usuário vê os próprios mundos" on public.worlds for select using (auth.uid() = user_id);
drop policy if exists "Usuário cria os próprios mundos" on public.worlds;
create policy "Usuário cria os próprios mundos" on public.worlds for insert with check (auth.uid() = user_id);
drop policy if exists "Usuário atualiza os próprios mundos" on public.worlds;
create policy "Usuário atualiza os próprios mundos" on public.worlds for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Usuário apaga os próprios mundos" on public.worlds;
create policy "Usuário apaga os próprios mundos" on public.worlds for delete using (auth.uid() = user_id);
