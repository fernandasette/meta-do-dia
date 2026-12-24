-- Rode uma vez no SQL Editor do Supabase.
-- O acesso fica limitado a quem tem login em Authentication -> Users.
-- Deixe "Allow new users to sign up" DESLIGADO para ninguém se cadastrar sozinho.
create table if not exists public.docs (
  col text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);
alter table public.docs enable row level security;
grant select, insert, update, delete on table public.docs to authenticated;
drop policy if exists "so os dois" on public.docs;
create policy "so os dois" on public.docs for all to authenticated
  using (true) with check (true);
alter publication supabase_realtime add table public.docs;
