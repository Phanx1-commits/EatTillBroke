-- EatTillBroke POS - Supabase schema
-- วิธีใช้: Supabase Dashboard -> SQL Editor -> วางทั้งหมดนี้ -> Run
-- (ลบตารางเก่าได้ถ้าต้องการ)

-- Stores
create table if not exists public.stores (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  store_type text,
  created_at timestamptz default now()
);

-- Menu items
create table if not exists public.menu_items (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references public.stores(id) on delete cascade,
  name text not null,
  price numeric not null default 0,
  category text,
  created_at timestamptz default now()
);

-- Sales
create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references public.stores(id) on delete cascade,
  total numeric not null default 0,
  payment text,
  note text,
  created_at timestamptz default now()
);

-- Sale items
create table if not exists public.sale_items (
  id uuid primary key default gen_random_uuid(),
  sale_id uuid references public.sales(id) on delete cascade,
  name text not null,
  price numeric not null default 0,
  qty int not null default 1
);

-- Expenses
create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references public.stores(id) on delete cascade,
  category text,
  amount numeric not null default 0,
  note text,
  created_at timestamptz default now()
);

-- Employees
create table if not exists public.employees (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references public.stores(id) on delete cascade,
  name text not null,
  role text,
  rate numeric default 0,
  created_at timestamptz default now()
);

-- Schedules
create table if not exists public.schedules (
  id uuid primary key default gen_random_uuid(),
  store_id uuid references public.stores(id) on delete cascade,
  employee_id uuid references public.employees(id) on delete cascade,
  work_date date,
  shift text
);

-- RLS: allow anon full access (สำหรับแอปนี้)
alter table public.stores enable row level security;
alter table public.menu_items enable row level security;
alter table public.sales enable row level security;
alter table public.sale_items enable row level security;
alter table public.expenses enable row level security;
alter table public.employees enable row level security;
alter table public.schedules enable row level security;

create policy "all_stores" on public.stores for all to anon, authenticated using (true) with check (true);
create policy "all_menu" on public.menu_items for all to anon, authenticated using (true) with check (true);
create policy "all_sales" on public.sales for all to anon, authenticated using (true) with check (true);
create policy "all_sale_items" on public.sale_items for all to anon, authenticated using (true) with check (true);
create policy "all_expenses" on public.expenses for all to anon, authenticated using (true) with check (true);
create policy "all_employees" on public.employees for all to anon, authenticated using (true) with check (true);
create policy "all_schedules" on public.schedules for all to anon, authenticated using (true) with check (true);

grant usage on schema public to anon, authenticated;
grant all on all tables in schema public to anon, authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;
