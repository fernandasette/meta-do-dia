# Meta do dia

App de metas diárias para motorista de aplicativo (Uber e 99). Mostra quanto
faturar por dia para pagar as contas do mês e recalcula os próximos dias a cada
lançamento.

- Site estático (GitHub Pages), instalável na tela de início do celular.
- Dados e login pelo Supabase (Postgres + e-mail e senha). O código não guarda
  nenhum dado pessoal; tudo fica no banco protegido por regras de acesso.
- `config.js` tem o endereço e a chave pública do Supabase; `supabase.sql` cria a tabela e as regras de acesso.
