-- Evolve Edge Services — contact / launch-list leads
-- Run this once in the Supabase SQL Editor.

create table if not exists public.contact_leads (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 120),
  email text not null check (email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  message text check (message is null or char_length(message) <= 4000),
  source text not null default 'launch-list' check (char_length(source) <= 60),
  status text not null default 'new' check (status in ('new', 'contacted', 'archived')),
  admin_notes text check (admin_notes is null or char_length(admin_notes) <= 2000),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists contact_leads_created_at_idx on public.contact_leads (created_at desc);
create index if not exists contact_leads_status_idx on public.contact_leads (status);

-- Keep updated_at fresh on every update
create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists contact_leads_set_updated_at on public.contact_leads;
create trigger contact_leads_set_updated_at
  before update on public.contact_leads
  for each row
  execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------
alter table public.contact_leads enable row level security;

drop policy if exists "public can insert leads" on public.contact_leads;
create policy "public can insert leads"
  on public.contact_leads
  for insert
  to anon
  with check (status = 'new' and admin_notes is null);

drop policy if exists "admin can read leads" on public.contact_leads;
create policy "admin can read leads"
  on public.contact_leads
  for select
  to authenticated
  using (true);

drop policy if exists "admin can update leads" on public.contact_leads;
create policy "admin can update leads"
  on public.contact_leads
  for update
  to authenticated
  using (true)
  with check (true);

drop policy if exists "admin can delete leads" on public.contact_leads;
create policy "admin can delete leads"
  on public.contact_leads
  for delete
  to authenticated
  using (true);
