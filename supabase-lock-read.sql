-- ═══════════════════════════════════════════════════════════════════
--  OPCIONAL — Fechar leitura do banco para exigir login também
--
--  Sem este SQL: qualquer um com a chave anon (visível no HTML) pode
--  consultar os dados via API, mesmo sem login.
--  Com este SQL: apenas usuários autenticados conseguem ler.
--
--  COMO USAR:
--  1) Abra: https://supabase.com/dashboard/project/xbpmcoqrgjyrhwzayxoq/sql/new
--  2) Cole este arquivo inteiro
--  3) Clique em "Run"
-- ═══════════════════════════════════════════════════════════════════

drop policy if exists "public read" on public.sj_presale_2026;
drop policy if exists "auth read"   on public.sj_presale_2026;

create policy "auth read" on public.sj_presale_2026
  for select using (auth.uid() is not null);
