-- Rode uma vez no SQL Editor do Supabase.
-- Troque os dois e-mails pelos de quem pode usar o app.
create table if not exists public.docs (
  col text not null,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);
alter table public.docs enable row level security;
drop policy if exists "so os dois" on public.docs;
create policy "so os dois" on public.docs for all to authenticated
  using ((auth.jwt() ->> 'email') in ('SEU-EMAIL@gmail.com', 'EMAIL-DELE@gmail.com'))
  with check ((auth.jwt() ->> 'email') in ('SEU-EMAIL@gmail.com', 'EMAIL-DELE@gmail.com'));
alter publication supabase_realtime add table public.docs;
