-- Run this entire script in Supabase > SQL Editor > New query.
create table if not exists public.trip_plan (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.trip_plan enable row level security;

grant select, insert, update on public.trip_plan to anon;

drop policy if exists "public can read trip plan" on public.trip_plan;
create policy "public can read trip plan"
  on public.trip_plan for select to anon
  using (true);

drop policy if exists "public can insert trip plan" on public.trip_plan;
create policy "public can insert trip plan"
  on public.trip_plan for insert to anon
  with check (true);

drop policy if exists "public can update trip plan" on public.trip_plan;
create policy "public can update trip plan"
  on public.trip_plan for update to anon
  using (true)
  with check (true);
