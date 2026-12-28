-- Run in a new Supabase project. No public data access.
begin;
create table if not exists public.replog_snapshots (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 created_at timestamptz not null default now(),
 envelope jsonb not null check (octet_length(envelope::text) <= 2800000)
);
alter table public.replog_snapshots enable row level security;
revoke all on table public.replog_snapshots from anon, authenticated;
grant select, insert, delete on table public.replog_snapshots to authenticated;
drop policy if exists replog_read_own on public.replog_snapshots;
drop policy if exists replog_insert_own on public.replog_snapshots;
drop policy if exists replog_delete_own on public.replog_snapshots;
create policy replog_read_own on public.replog_snapshots for select to authenticated using ((select auth.uid()) = user_id);
create policy replog_insert_own on public.replog_snapshots for insert to authenticated with check ((select auth.uid()) = user_id);
create policy replog_delete_own on public.replog_snapshots for delete to authenticated using ((select auth.uid()) = user_id);
commit;
