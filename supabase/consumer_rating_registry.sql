begin;
create table if not exists public.review_platforms (
 id uuid primary key default gen_random_uuid(),
 name text not null unique,
 website_url text not null check (website_url like 'https://%')
);
create table if not exists public.consumer_review_snapshots (
 id uuid primary key default gen_random_uuid(),
 product_id uuid not null references public.products(id) on delete cascade,
 platform_id uuid not null references public.review_platforms(id),
 source_url text not null check (source_url like 'https://%'),
 market text not null default 'unspecified',
 formulation_key text not null default 'unverified',
 review_pool_key text not null,
 rating numeric not null,
 rating_scale numeric not null default 5 check (rating_scale>1),
 reported_count integer not null check (reported_count>0),
 count_kind text not null check (count_kind in ('ratings','reviews','unspecified')),
 checked_at timestamptz not null default now(),
 approved boolean not null default false,
 reuse_cleared boolean not null default false,
 identity_verified boolean not null default false,
 notes text,
 check (rating>=1 and rating<=rating_scale),
 unique(product_id,platform_id,source_url,checked_at)
);
alter table public.review_platforms enable row level security;
alter table public.consumer_review_snapshots enable row level security;
revoke all on public.consumer_review_snapshots from anon, authenticated;
grant select on public.consumer_review_snapshots to anon, authenticated;
grant select on public.review_platforms to anon, authenticated;
drop policy if exists public_platform_read on public.review_platforms;
create policy public_platform_read on public.review_platforms for select to anon,authenticated using (true);
drop policy if exists approved_review_read on public.consumer_review_snapshots;
create policy approved_review_read on public.consumer_review_snapshots for select to anon,authenticated using (approved and reuse_cleared and identity_verified and formulation_key<>'unverified' and exists(select 1 from public.products p join public.brands b on b.id=p.brand_id where p.id=product_id and p.published and b.published));
create or replace view public.consumer_product_scores with (security_invoker=true) as
with latest as (
 select distinct on (product_id,review_pool_key) *
 from public.consumer_review_snapshots
 where approved and reuse_cleared and identity_verified and formulation_key<>'unverified'
 order by product_id,review_pool_key,checked_at desc,id
)
select l.product_id, round(avg(l.rating*5/l.rating_scale),2) as score,
 sum(l.reported_count) as count, count(*) as pools,
 max(l.checked_at) as checked_at,
 jsonb_agg(jsonb_build_object('name',r.name,'url',l.source_url,'score',l.rating,'scale',l.rating_scale,'count',l.reported_count,'countKind',l.count_kind,'market',l.market,'checkedAt',l.checked_at)) as sources
from latest l join public.review_platforms r on r.id=l.platform_id
group by l.product_id;
create or replace view public.consumer_brand_scores with (security_invoker=true) as
select p.brand_id,round(avg(s.score),2) as score,count(*) as products,sum(s.count) as count
from public.consumer_product_scores s join public.products p on p.id=s.product_id
where p.published group by p.brand_id;
grant select on public.consumer_product_scores,public.consumer_brand_scores to anon,authenticated;
insert into public.review_platforms(name,website_url) values
('iHerb','https://www.iherb.com'),('Ulta','https://www.ulta.com'),('YesStyle','https://www.yesstyle.com'),('Boots','https://www.boots.com'),('Lookfantastic','https://www.lookfantastic.com'),('Easypara','https://www.easypara.com'),('Amazon','https://www.amazon.com'),('Sephora','https://www.sephora.com'),('Olive Young','https://global.oliveyoung.com'),('Dermstore','https://www.dermstore.com') on conflict(name) do nothing;
commit;
