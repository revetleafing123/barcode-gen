-- Run once in Supabase SQL Editor for the chosen project.
create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 120),
  sku text not null check (char_length(sku) between 1 and 64),
  category text default 'General',
  product_image_path text,
  price numeric(12,2) check (price is null or price >= 0),
  barcode_value text,
  barcode_format text not null default 'CODE128',
  barcode_png_path text,
  barcode_svg_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint products_owner_sku_unique unique(user_id, sku)
);

alter table public.products add column if not exists product_image_path text;
alter table public.products enable row level security;
drop policy if exists "Users manage their own products" on public.products;
create policy "Users manage their own products" on public.products
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

grant select, insert, update, delete on public.products to authenticated;

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('product-barcodes','product-barcodes',false,5242880,array['image/png','image/svg+xml'])
on conflict (id) do nothing;

drop policy if exists "Users access own barcode files" on storage.objects;
create policy "Users access own barcode files" on storage.objects
  for all to authenticated using (bucket_id='product-barcodes' and (storage.foldername(name))[1]=auth.uid()::text)
  with check (bucket_id='product-barcodes' and (storage.foldername(name))[1]=auth.uid()::text);
