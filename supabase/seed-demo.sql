-- Run after setup.sql, in Supabase SQL Editor. Safe to re-run: existing owner/SKU rows are kept.
-- Creates 20 demo supermarket products for the signed-up ordinary account.
do $$
declare
  demo_user_id uuid;
begin
  select id into demo_user_id
  from auth.users
  where lower(email) = lower('infoexplorewings@gmail.com')
  order by created_at desc
  limit 1;

  if demo_user_id is null then
    raise exception 'Demo account not found in auth.users; create the account first.';
  end if;

  insert into public.products
    (user_id, name, sku, category, price, barcode_value, barcode_format, product_image_path)
  values
    (demo_user_id,'Cavendish Bananas','BAN-001','Produce',1.49,null,'CODE128','https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&q=80'),
    (demo_user_id,'Organic Bananas','BAN-002','Produce',2.29,null,'CODE128','https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&q=80'),
    (demo_user_id,'Gala Apples','APP-001','Produce',2.49,null,'CODE128','https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&q=80'),
    (demo_user_id,'Honeycrisp Apples','APP-002','Produce',3.99,null,'CODE128','https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&q=80'),
    (demo_user_id,'Whole Milk, 1 gal','MLK-001','Dairy',4.29,null,'CODE128','https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=400&q=80'),
    (demo_user_id,'2% Milk, 1 gal','MLK-002','Dairy',4.19,null,'CODE128','https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=400&q=80'),
    (demo_user_id,'Large Brown Eggs, 6 ct','EGG-001','Dairy',2.99,null,'CODE128','https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=400&q=80'),
    (demo_user_id,'Large Brown Eggs, 12 ct','EGG-002','Dairy',4.79,null,'CODE128','https://images.unsplash.com/photo-1488459716781-31db52582fe9?w=400&q=80'),
    (demo_user_id,'Whole Wheat Bread','BRD-001','Bakery',3.49,null,'CODE128','https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&q=80'),
    (demo_user_id,'Multigrain Bread','BRD-002','Bakery',3.99,null,'CODE128','https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400&q=80'),
    (demo_user_id,'Corn Flakes Cereal','CER-001','Breakfast',4.29,null,'CODE128','https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=400&q=80'),
    (demo_user_id,'Honey Oat Cereal','CER-002','Breakfast',4.49,null,'CODE128','https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=400&q=80'),
    (demo_user_id,'Penne Pasta, 1 lb','PST-001','Pantry',1.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Spaghetti Pasta, 1 lb','PST-002','Pantry',1.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Classic Tomato Pasta Sauce','SAU-001','Pantry',2.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Basil Tomato Pasta Sauce','SAU-002','Pantry',3.29,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Extra Virgin Olive Oil','OIL-001','Pantry',10.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Cooking Olive Oil','OIL-002','Pantry',8.49,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Long Grain Rice, 2 lb','RIC-001','Pantry',3.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80'),
    (demo_user_id,'Basmati Rice, 2 lb','RIC-002','Pantry',5.99,null,'CODE128','https://images.unsplash.com/photo-1587049352851-8d4e89133924?w=400&q=80')
  on conflict (user_id, sku) do nothing;
end $$;
