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

-- Para a tela de login dizer se o erro foi no e-mail ou na senha.
create or replace function public.email_existe(e text) returns boolean
language sql security definer set search_path = '' stable as $$
  select exists (select 1 from auth.users where lower(email) = lower(trim(e)));
$$;
grant execute on function public.email_existe(text) to anon, authenticated;
