-- 카드(결제 수단)와 카드별 명세서 주기. 기록에 card_id가 없으면 현금·계좌이체.
create table if not exists public.cards (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 20),
  cycle_start smallint not null default 1 check (cycle_start between 1 and 28), -- 명세서 시작일: 8이면 8일~다음달 7일
  pay_day smallint check (pay_day between 1 and 31),                             -- 결제일(선택)
  hidden boolean not null default false,                                          -- 안 쓰는 카드(기록이 있어 지울 수 없을 때)
  sort smallint not null default 0,
  created_by text not null default lower(auth.jwt() ->> 'email'),
  created_at timestamptz not null default now()
);
alter table public.cards enable row level security;
create policy "members select cards" on public.cards for select using ((select public.is_member()));
create policy "members insert cards" on public.cards for insert with check ((select public.is_member()));
create policy "members update cards" on public.cards for update using ((select public.is_member())) with check ((select public.is_member()));
create policy "members delete cards" on public.cards for delete using ((select public.is_member()));

alter table public.entries add column if not exists card_id uuid references public.cards(id) on delete restrict;
create index if not exists entries_card_id_idx on public.entries(card_id);

do $$ begin
  if exists (select 1 from pg_publication where pubname='supabase_realtime')
     and not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and tablename='cards') then
    alter publication supabase_realtime add table public.cards;
  end if;
end $$;
