-- Run in Supabase SQL Editor. Private-only v0.2; business data deliberately prohibited.
create extension if not exists pgcrypto;
create table if not exists public.projects (id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade, scope text not null default 'private' check(scope='private'), name text not null, outcome text not null default '', done boolean not null default false, created_at timestamptz not null default now());
create table if not exists public.tasks (id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade, scope text not null default 'private' check(scope='private'), title text not null, status text not null default 'inbox' check(status in ('inbox','next','waiting','someday','done')), project_id uuid references public.projects(id) on delete set null, context text not null default '', notes text not null default '', due_date date, followup_date date, created_at timestamptz not null default now());
create table if not exists public.reviews (id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade, scope text not null default 'private' check(scope='private'), checks jsonb not null default '[]'::jsonb, notes text not null default '', created_at timestamptz not null default now());
create index if not exists tasks_user_status on public.tasks(user_id,status);
create index if not exists projects_user on public.projects(user_id);
create index if not exists reviews_user on public.reviews(user_id);
alter table public.tasks enable row level security;
alter table public.projects enable row level security;
alter table public.reviews enable row level security;
revoke all on public.tasks,public.projects,public.reviews from anon;
grant select,insert,update,delete on public.tasks,public.projects,public.reviews to authenticated;
drop policy if exists tasks_owner on public.tasks;
create policy tasks_owner on public.tasks for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop policy if exists projects_owner on public.projects;
create policy projects_owner on public.projects for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
drop policy if exists reviews_owner on public.reviews;
create policy reviews_owner on public.reviews for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
-- Ensure a task's project belongs to the same user, not merely to another accessible id.
create or replace function public.check_task_project_owner() returns trigger language plpgsql security definer set search_path = '' as $$ begin if new.project_id is not null and not exists(select 1 from public.projects p where p.id=new.project_id and p.user_id=new.user_id and p.scope=new.scope) then raise exception 'Project does not belong to this user and scope'; end if; return new; end $$;
drop trigger if exists enforce_task_project_owner on public.tasks;
create trigger enforce_task_project_owner before insert or update of project_id,user_id,scope on public.tasks for each row execute function public.check_task_project_owner();
