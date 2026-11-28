-- Chess Trainer: одна таблица для всех данных. Каждый видит только свои строки.
create table if not exists public.docs (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  k text not null,
  kind text,
  v jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, k)
);
create index if not exists docs_kind on public.docs (user_id, kind);
alter table public.docs enable row level security;
drop policy if exists "own rows" on public.docs;
create policy "own rows" on public.docs for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
