-- Radensmart initial schema
-- Run this file in the Supabase SQL Editor.
-- RLS is enabled without public policies by design. Server-side access
-- must use the service-role key and must never expose it to browsers.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
    id uuid primary key references auth.users(id) on delete cascade,
    telegram_id bigint unique,
    display_name text,
    role text not null default 'customer'
        check (role in ('customer', 'admin')),
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table if not exists public.categories (
    id uuid primary key default gen_random_uuid(),
    name text not null unique,
    slug text not null unique,
    is_active boolean not null default true,
    created_at timestamptz not null default now()
);

create table if not exists public.products (
    id uuid primary key default gen_random_uuid(),
    category_id uuid references public.categories(id) on delete set null,
    name text not null,
    description text,
    supplier_name text,
    cost_price bigint not null default 0 check (cost_price >= 0),
    sell_price bigint not null default 0 check (sell_price >= 0),
    availability_status text not null default 'check_stock'
        check (availability_status in ('available', 'check_stock', 'out_of_stock')),
    warranty_days integer not null default 0 check (warranty_days >= 0),
    is_active boolean not null default true,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table if not exists public.orders (
    id uuid primary key default gen_random_uuid(),
    order_code text not null unique,
    buyer_profile_id uuid references public.profiles(id) on delete set null,
    buyer_telegram_id bigint,
    product_id uuid references public.products(id) on delete set null,
    product_name_snapshot text not null,
    quantity integer not null default 1 check (quantity > 0),
    cost_price_snapshot bigint not null check (cost_price_snapshot >= 0),
    sell_price_snapshot bigint not null check (sell_price_snapshot >= 0),
    payment_method text,
    payment_reference text unique,
    status text not null default 'pending_payment'
        check (status in (
            'pending_payment',
            'paid_need_stock',
            'processing',
            'delivered',
            'expired',
            'failed_out_of_stock',
            'refunded'
        )),
    expires_at timestamptz,
    paid_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table if not exists public.order_logs (
    id bigint generated always as identity primary key,
    order_id uuid not null references public.orders(id) on delete cascade,
    old_status text,
    new_status text not null,
    actor text not null default 'system',
    note text,
    created_at timestamptz not null default now()
);

create index if not exists idx_products_active
    on public.products (is_active, category_id);

create index if not exists idx_orders_buyer_telegram
    on public.orders (buyer_telegram_id, created_at desc);

create index if not exists idx_orders_status
    on public.orders (status, created_at);

create index if not exists idx_order_logs_order
    on public.order_logs (order_id, created_at);

alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.order_logs enable row level security;

-- No anon/authenticated policies are created in this initial migration.
-- Add narrowly scoped policies only after the authentication model is designed.
