-- ============================================================
-- 碎形 · SHRED & SHAPE 云端分享表
-- 用法：Supabase 控制台 → SQL Editor → 新建查询 → 粘贴 → Run（一次即可）
-- 项目：tafei-cloud (kwkewmhmxyjmzdjyutwa)
-- ============================================================

create table if not exists public.shredder_shares (
  id text primary key,
  data text not null,
  created_at timestamptz not null default now()
);

alter table public.shredder_shares enable row level security;

-- 匿名访客可以写入（只允许短 id 和有限长度的加密数据）
drop policy if exists "shredder_shares_insert" on public.shredder_shares;
create policy "shredder_shares_insert"
  on public.shredder_shares
  for insert
  to anon, authenticated
  with check (
    char_length(id) between 6 and 32
    and char_length(data) <= 400000
  );

-- 任何人凭 id 可读（内容为 AES-GCM 密文，密钥只在分享链接里）
drop policy if exists "shredder_shares_select" on public.shredder_shares;
create policy "shredder_shares_select"
  on public.shredder_shares
  for select
  to anon, authenticated
  using (true);

grant select, insert on public.shredder_shares to anon, authenticated;
