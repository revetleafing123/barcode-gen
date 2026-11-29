import { createClient } from '@supabase/supabase-js';
const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY as string | undefined;
export const supabaseConfigured = Boolean(url && key);
export const supabase = supabaseConfigured ? createClient(url!, key!) : null;
export type Product = { id:string; user_id:string; name:string; sku:string; category:string|null; product_image_path:string|null; price:number|null; barcode_value:string|null; barcode_format:string; barcode_png_path:string|null; barcode_svg_path:string|null; created_at:string; updated_at:string };
