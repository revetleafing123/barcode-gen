# TODO

- [ ] Supabase login and user-scoped sessions: Users can sign in and sign out using Supabase Authentication; signed-in sessions persist appropriately; protected product data is unavailable to unauthenticated users.
- [ ] Product records and management: Users can create and edit store products with agreed fields, including a unique SKU; duplicate SKUs are rejected clearly; products are associated with the authenticated user.
- [ ] Searchable product table: Users can browse and search their products in a table, including product/SKU and barcode status.
- [ ] SKU-linked internal barcode: Generate an internal barcode value and visual for a product and link it to the product record and SKU; support internal product use rather than claiming GS1 retail assignment.
- [ ] Regeneration behavior: Regenerate a barcode image while preserving its barcode value; changing the barcode value is a separate explicit action.
- [ ] Durable barcode assets: Persist barcode PNG/SVG assets in Supabase object storage and associate their references with the product record.
- [ ] Preview and downloads: Preview a product barcode and download it as PNG or SVG.
- [ ] Supermarket demo catalog: Seed 20 representative supermarket products (groceries, pantry, dairy, bakery, produce, beverages and household essentials) with a relevant product image for each, scoped to the ordinary demo account; the seed is safe to run after the products schema exists.
