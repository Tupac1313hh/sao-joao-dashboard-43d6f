-- ═══════════════════════════════════════════════════════════════════
--  SÃO JOÃO — Dashboard de Pré-Venda 2026
--  Setup da tabela no Supabase
--
--  COMO USAR:
--  1) Abra: https://supabase.com/dashboard/project/xbpmcoqrgjyrhwzayxoq/sql/new
--  2) Cole este arquivo inteiro
--  3) Clique em "Run" (ou Ctrl+Enter)
--  4) Pronto — a tabela é criada e os 28 dias de 2026 são inseridos
-- ═══════════════════════════════════════════════════════════════════

-- 1. Criar tabela
create table if not exists public.sj_presale_2026 (
  date        date         primary key,
  qty         integer      not null check (qty >= 0),
  total       numeric(10,2) not null check (total >= 0),
  updated_at  timestamptz  default now()
);

-- 2. Habilitar Row Level Security
alter table public.sj_presale_2026 enable row level security;

-- 3. Policies — leitura pública, escrita apenas para usuários autenticados
drop policy if exists "public read"  on public.sj_presale_2026;
drop policy if exists "auth write"   on public.sj_presale_2026;
drop policy if exists "auth update"  on public.sj_presale_2026;
drop policy if exists "auth delete"  on public.sj_presale_2026;

create policy "public read" on public.sj_presale_2026
  for select using (true);

create policy "auth write" on public.sj_presale_2026
  for insert with check (auth.uid() is not null);

create policy "auth update" on public.sj_presale_2026
  for update using (auth.uid() is not null) with check (auth.uid() is not null);

create policy "auth delete" on public.sj_presale_2026
  for delete using (auth.uid() is not null);

-- 4. Seed — inserir os 28 dias de 2026 já informados
insert into public.sj_presale_2026 (date, qty, total) values
  ('2026-03-25', 16, 1110),
  ('2026-03-26', 26, 1765),
  ('2026-03-27',  8,  660),
  ('2026-03-28', 24, 1650),
  ('2026-03-29', 24, 1770),
  ('2026-03-30', 28, 1945),
  ('2026-03-31', 25, 1695),
  ('2026-04-01', 18, 1210),
  ('2026-04-02',  9,  605),
  ('2026-04-03', 14,  985),
  ('2026-04-04', 22, 1540),
  ('2026-04-05', 35, 2510),
  ('2026-04-06', 22, 1520),
  ('2026-04-07', 26, 1840),
  ('2026-04-08', 19, 1295),
  ('2026-04-09', 52, 3705),
  ('2026-04-10',  1,   80),
  ('2026-04-11', 48, 3380),
  ('2026-04-12', 19, 1285),
  ('2026-04-13', 48, 3265),
  ('2026-04-14', 43, 3030),
  ('2026-04-15', 27, 1835),
  ('2026-04-16', 37, 2590),
  ('2026-04-17', 32, 2290),
  ('2026-04-18', 48, 3100),
  ('2026-04-19', 43, 3200),
  ('2026-04-20', 52, 3670),
  ('2026-04-21', 51, 3510)
on conflict (date) do nothing;
