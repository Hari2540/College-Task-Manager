-- Run in Supabase SQL editor. Create your sole user in Authentication > Users first.
-- Replace the UUID below with your actual user ID before running.
create table if not exists public.planner (
 owner uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null check (jsonb_typeof(payload) = 'object'),
 version bigint not null default 0
);
alter table public.planner enable row level security;
revoke all on public.planner from anon;
grant select, insert, update on public.planner to authenticated;
drop policy if exists sole_owner on public.planner;
create policy sole_owner on public.planner for all to authenticated
 using (owner = auth.uid() and auth.uid() = 'REPLACE_WITH_YOUR_USER_UUID'::uuid)
 with check (owner = auth.uid() and auth.uid() = 'REPLACE_WITH_YOUR_USER_UUID'::uuid);
