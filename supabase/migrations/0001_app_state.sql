-- Pulsform: synk av appens data mellan enheter (dator och iPhone).
-- Passen och övningarna ligger i schema.json i appen (enda källan) och behöver inga tabeller.
-- Här sparas bara din egen data: avbockade set, vikter, reps, kropp, kost och kreatin.

create table if not exists public.app_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

-- Bara inloggade användare får gå via API:t (RLS nedan begränsar till egen rad).
revoke all on public.app_state from anon;
grant select, insert, update on public.app_state to authenticated;

-- Varje användare kan bara läsa och skriva sin egen rad.
drop policy if exists "app_state_select_own" on public.app_state;
create policy "app_state_select_own" on public.app_state
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "app_state_insert_own" on public.app_state;
create policy "app_state_insert_own" on public.app_state
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "app_state_update_own" on public.app_state;
create policy "app_state_update_own" on public.app_state
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
