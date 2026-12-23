-- Marketly starter schema for a dedicated Supabase project.
create extension if not exists pgcrypto;
create type public.marketly_role as enum ('customer','seller','admin');
create type public.order_status as enum ('pending','confirmed','shipped','delivered','cancelled');
create table public.profiles (id uuid primary key references auth.users(id) on delete cascade, full_name text not null default '', role public.marketly_role not null default 'customer', created_at timestamptz not null default now());
create table public.shops (id uuid primary key default gen_random_uuid(), owner_id uuid not null references public.profiles(id) on delete cascade, name text not null, description text not null default '', status text not null default 'pending' check(status in ('pending','active','paused')), created_at timestamptz not null default now());
create table public.products (id uuid primary key default gen_random_uuid(), shop_id uuid not null references public.shops(id) on delete cascade, name text not null, description text not null default '', category text not null, price numeric(12,2) not null check(price>=0), image_url text, stock integer not null default 0 check(stock>=0), is_active boolean not null default true, created_at timestamptz not null default now());
create table public.orders (id uuid primary key default gen_random_uuid(), customer_id uuid not null references public.profiles(id), status public.order_status not null default 'pending', total numeric(12,2) not null check(total>=0), shipping_name text not null, shipping_email text not null, shipping_address text not null, created_at timestamptz not null default now());
create table public.order_items (id uuid primary key default gen_random_uuid(), order_id uuid not null references public.orders(id) on delete cascade, product_id uuid references public.products(id) on delete set null, product_name text not null, unit_price numeric(12,2) not null check(unit_price>=0), quantity integer not null check(quantity>0));
alter table public.profiles enable row level security; alter table public.shops enable row level security; alter table public.products enable row level security; alter table public.orders enable row level security; alter table public.order_items enable row level security;
create policy "Own profile read" on public.profiles for select to authenticated using(auth.uid()=id);
create policy "Own profile insert" on public.profiles for insert to authenticated with check(auth.uid()=id);
create policy "Own profile update" on public.profiles for update to authenticated using(auth.uid()=id) with check(auth.uid()=id);
create policy "Active products public" on public.products for select to anon,authenticated using(is_active=true);
create policy "Shop owner manages shop" on public.shops for all to authenticated using(owner_id=auth.uid()) with check(owner_id=auth.uid());
create policy "Shop owner manages products" on public.products for all to authenticated using(exists(select 1 from public.shops s where s.id=shop_id and s.owner_id=auth.uid())) with check(exists(select 1 from public.shops s where s.id=shop_id and s.owner_id=auth.uid()));
create policy "Customer reads own orders" on public.orders for select to authenticated using(customer_id=auth.uid());
create policy "Customer creates own orders" on public.orders for insert to authenticated with check(customer_id=auth.uid());
create policy "Customer reads own order items" on public.order_items for select to authenticated using(exists(select 1 from public.orders o where o.id=order_id and o.customer_id=auth.uid()));
