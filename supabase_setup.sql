-- DailyTask v2.0 — jalankan sekali di Supabase > SQL Editor
create table if not exists public.user_data (
  id uuid primary key references auth.users(id) on delete cascade,
  tasks jsonb not null default '[]'::jsonb,
  settings jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

drop policy if exists "Users can read own DailyTask data" on public.user_data;
create policy "Users can read own DailyTask data"
on public.user_data for select
to authenticated
using (auth.uid() = id);

drop policy if exists "Users can insert own DailyTask data" on public.user_data;
create policy "Users can insert own DailyTask data"
on public.user_data for insert
to authenticated
with check (auth.uid() = id);

drop policy if exists "Users can update own DailyTask data" on public.user_data;
create policy "Users can update own DailyTask data"
on public.user_data for update
to authenticated
using (auth.uid() = id)
with check (auth.uid() = id);

drop policy if exists "Users can delete own DailyTask data" on public.user_data;
create policy "Users can delete own DailyTask data"
on public.user_data for delete
to authenticated
using (auth.uid() = id);

grant select, insert, update, delete on public.user_data to authenticated;
