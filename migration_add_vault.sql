-- お金の帳簿：暗号化した記録を置く表（1回だけ実行。何度実行しても安全）
-- 中身はブラウザ側で合言葉から作った鍵で暗号化してから入る。
create table if not exists public.money_vault (
  id text primary key,
  kind text not null check (kind in ('meta','tab','entry','cfg')),
  body text not null,
  iv text not null default '',
  updated_at timestamptz not null default now()
);
alter table public.money_vault enable row level security;
grant select, insert, update, delete on public.money_vault to anon;
drop policy if exists "money_vault_anon_all" on public.money_vault;
create policy "money_vault_anon_all" on public.money_vault
  for all to anon using (true) with check (true);
notify pgrst, 'reload schema';
