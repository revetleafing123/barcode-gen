# Stockmark — Product Barcode Studio

A fast, browser-first product barcode demo built with React, TypeScript, Vite and Supabase. The app uses Supabase Auth, user-owned Postgres product rows protected by RLS, and a private Storage bucket for PNG/SVG barcode files. Barcodes are Code 128 and intended for internal store use.

## Supabase setup

1. In the selected Supabase project, open **SQL Editor** and run [`supabase/setup.sql`](supabase/setup.sql). This creates the products table, per-user row-level security policies, and private `product-barcodes` bucket/policy. It is additive and does not drop product data.
2. In **Authentication → URL Configuration**, set the Site URL to the app's deployed origin and add the Manus Preview and deployed origins to allowed redirect URLs if email confirmation is enabled.
3. In **Authentication → Providers → Email**, enable email/password sign-in. For a quick demo, decide whether email confirmation should be enabled (recommended outside a demo).
4. The app is configured with `VITE_SUPABASE_URL` and `VITE_SUPABASE_PUBLISHABLE_KEY`. These are browser-facing values; **never** use the database password or `sb_secret` in frontend code. Supabase RLS is mandatory.

## Run locally

```bash
npm install
npm run dev
```

## Demo behavior

- Email/password sign-up and sign-in use Supabase Auth.
- Create/edit products with name, unique-per-user SKU, category and optional USD price.
- New product barcode value encodes its SKU using Code 128. Regenerate image preserves the value; “Change barcode value” is intentionally a separate concept from image regeneration.
- PNG/SVG are generated in-browser and uploaded to private object storage. PNG/SVG downloads render on demand from the saved value, so the app does not rely on a publicly exposed asset URL.
- SKU uniqueness is enforced per authenticated user. User data and bucket paths are scoped through RLS.

The SQL is **not automatically applied** by the app; it must be run once in Supabase SQL Editor. Product fields are intentionally compact for a same-day demo.

## Supermarket sample catalog

After running `supabase/setup.sql`, run [`supabase/seed-demo.sql`](supabase/seed-demo.sql) in the SQL Editor to add 20 sample grocery, produce, dairy, bakery and pantry products to the account `infoexplorewings@gmail.com`. The seed uses idempotent per-user SKU conflicts and product image paths to generated product packshots. Sample products start without barcodes; open a product and use **Generate barcode** to create and store its SKU barcode assets.
